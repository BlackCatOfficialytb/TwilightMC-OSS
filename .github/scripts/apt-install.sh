#!/usr/bin/env bash
# Install Ubuntu packages on GitHub runners with bounded IPv4 acquires and a
# loud kernel.org mirror failover.
#
# Why: on the AWS US-West runners the default Ubuntu mirrors sat in `Get:`/`Ign:`
# for 25-45 minutes before failing. Live incident logs also showed
# `apt-get update` succeeding while `apt-get install` stalled on
# us-west-2.ec2.archive.ubuntu.com, so the failover covers BOTH calls.
#
# No silent suppression: every failure stays in the log and exits non-zero.
#
# Usage: bash .github/scripts/apt-install.sh <package> [<package> ...]
set -euo pipefail

[ "$#" -gt 0 ] || { echo "::error::No packages specified" >&2; exit 2; }
PACKAGES=("$@")

# IPv4-only + short per-request timeouts: every acquire is bounded and visible.
APT_OPTS=(
  -o Acquire::ForceIPv4=true
  -o Acquire::http::Timeout=15
  -o Acquire::https::Timeout=15
  -o Acquire::Retries=2
  -o Acquire::http::Pipeline-Depth=0
)

apt_update() {
  sudo timeout 90s apt-get "${APT_OPTS[@]}" update
}

apt_install() {
  sudo timeout 300s apt-get "${APT_OPTS[@]}" install -y --no-install-recommends "$@"
}

# runner-images#15501 ships an empty deb822 ubuntu.sources on some Ubuntu
# 26.04 images. File existence is not enough: apt needs at least one active
# binary `deb` line or non-empty `URIs:` field.
apt_sources_active() {
  local file
  for file in /etc/apt/sources.list /etc/apt/sources.list.d/*.list; do
    [ -f "$file" ] || continue
    if grep -Eq '^[[:space:]]*deb[[:space:]]+(\[[^]]*\][[:space:]]+)?[^[:space:]#]' "$file"; then
      return 0
    fi
  done
  for file in /etc/apt/sources.list.d/*.sources; do
    [ -f "$file" ] || continue
    if grep -Eq '^[[:space:]]*URIs:[[:space:]]*[^[:space:]#]' "$file"; then
      return 0
    fi
  done
  return 1
}

# Writes a complete deb822 source definition because rewriting an empty file
# cannot recover it. Fails loudly when the release codename is unavailable or
# the file cannot be installed.
provision_kernel_mirror_sources() {
  local codename base target tmp
  codename="$(. /etc/os-release 2>/dev/null; printf '%s' "${VERSION_CODENAME:-}")"
  if [ -z "$codename" ]; then
    echo "::error::cannot provision fallback apt sources: VERSION_CODENAME is missing from /etc/os-release" >&2
    exit 1
  fi
  base="https://mirrors.edge.kernel.org/ubuntu/"
  if [ "$(dpkg --print-architecture)" = "arm64" ]; then
    base="https://mirrors.edge.kernel.org/ubuntu-ports/"
  fi
  echo "::warning::No active apt sources found (runner-images #15501); provisioning fallback kernel.org deb822 ubuntu.sources..."
  target=/etc/apt/sources.list.d/ubuntu.sources
  tmp="$(mktemp)"
  cat >"$tmp" <<EOF
Types: deb
URIs: ${base}
Suites: ${codename} ${codename}-updates ${codename}-security
Components: main universe
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
EOF
  if ! sudo install -m 0644 "$tmp" "$target"; then
    rm -f "$tmp"
    echo "::error::failed to install fallback apt source at ${target}" >&2
    exit 1
  fi
  rm -f "$tmp"
  echo "provisioned ${target} for ${codename} via ${base}"
}

# Rewrites only the default Ubuntu archive hosts (EC2/Azure/archive/ports) and
# aborts loudly when a source file cannot be read or rewritten.
switch_to_kernel_mirror() {
  local base="https://mirrors.edge.kernel.org/ubuntu/"
  if [ "$(dpkg --print-architecture)" = "arm64" ]; then
    base="https://mirrors.edge.kernel.org/ubuntu-ports/"
  fi
  echo "apt sources -> ${base}"
  local file found=0
  for file in /etc/apt/sources.list /etc/apt/sources.list.d/ubuntu.sources; do
    [ -f "$file" ] || continue
    found=1
    if ! sudo sed -i -E "s#https?://([a-z0-9.-]+\.)?(ec2\.archive\.ubuntu\.com|azure\.archive\.ubuntu\.com|archive\.ubuntu\.com|ports\.ubuntu\.com)(/ubuntu-ports|/ubuntu)?/?#${base}#g" "$file"; then
      echo "::error::failed to rewrite apt sources in ${file}" >&2
      exit 1
    fi
    echo "rewrote apt sources in ${file}"
  done
  if [ "$found" -eq 0 ]; then
    echo "::error::no apt sources file found to rewrite" >&2
    exit 1
  fi
}

if ! (apt_update && apt_install "${PACKAGES[@]}"); then
  echo "::warning::apt-get update/install failed or timed out on default Ubuntu mirror; checking apt sources before kernel.org failover..."
  if apt_sources_active; then
    switch_to_kernel_mirror
  else
    provision_kernel_mirror_sources
  fi
  if ! (apt_update && apt_install "${PACKAGES[@]}"); then
    echo "::error::apt-get failed after mirror failover" >&2
    exit 1
  fi
fi
