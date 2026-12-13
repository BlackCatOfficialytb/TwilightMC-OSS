#!/usr/bin/env bash
# Install Ubuntu packages on GitHub runners with bounded IPv4 acquires and a
# loud mirror failover.
#
# Why: on the AWS US-West runners the default Ubuntu mirrors sat in `Get:`/`Ign:`
# for 25-45 minutes before failing. Live incident logs also showed
# `apt-get update` succeeding while `apt-get install` stalled on
# us-west-2.ec2.archive.ubuntu.com, so the failover covers BOTH calls.
#
# Failover order:
#   1. the runner's existing sources (fast path, unchanged)
#   2. canonical Ubuntu mirrors: archive.ubuntu.com + security.ubuntu.com on
#      amd64, or ports.ubuntu.com on arm64
#   3. the HTTPS kernel.org mirror as a last resort
#
# runner-images#15501 ships an empty deb822 ubuntu.sources on some images, so
# the failover provisions a complete source file when no active entry exists.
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
  local secs="${1:-90s}"
  sudo timeout "$secs" apt-get "${APT_OPTS[@]}" update
}

apt_install() {
  local secs="$1"
  shift
  sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=l timeout "$secs" apt-get "${APT_OPTS[@]}" install -y --no-install-recommends "$@"
}

# True when apt has at least one active Ubuntu archive source: a `deb` line
# pointing at archive/security/ports in a one-line source file, or a non-empty
# `URIs:` field pointing at one of those hosts in a deb822 `.sources` file.
# Third-party lists (Microsoft, Google, GitHub CLI) do not count, and an empty
# ubuntu.sources (runner-images#15501) fails this check.
apt_sources_active() {
  local file
  for file in /etc/apt/sources.list /etc/apt/sources.list.d/*.list; do
    [ -f "$file" ] || continue
    if grep -Eq '^[[:space:]]*deb[[:space:]]+(\[[^]]*\][[:space:]]+)?[^#]*(archive\.ubuntu\.com|security\.ubuntu\.com|ports\.ubuntu\.com)' "$file"; then
      return 0
    fi
  done
  for file in /etc/apt/sources.list.d/*.sources; do
    [ -f "$file" ] || continue
    if grep -Eq '^[[:space:]]*URIs:[[:space:]]*[^#]*(archive\.ubuntu\.com|security\.ubuntu\.com|ports\.ubuntu\.com)' "$file"; then
      return 0
    fi
  done
  return 1
}

# Sets the canonical Ubuntu mirror bases for the runner architecture.
canonical_mirror_bases() {
  if [ "$(dpkg --print-architecture)" = "arm64" ]; then
    ARCHIVE_BASE="http://ports.ubuntu.com/ubuntu-ports/"
    SECURITY_BASE="$ARCHIVE_BASE"
  else
    ARCHIVE_BASE="http://archive.ubuntu.com/ubuntu/"
    SECURITY_BASE="http://security.ubuntu.com/ubuntu/"
  fi
}

# Rewrites known Ubuntu mirror hosts (including regional EC2/Azure hosts) to the
# canonical archive/security hosts. Aborts loudly when nothing was rewritten.
switch_to_canonical_mirrors() {
  local file found=0
  canonical_mirror_bases
  echo "apt sources -> ${ARCHIVE_BASE} and ${SECURITY_BASE}"
  for file in /etc/apt/sources.list /etc/apt/sources.list.d/*.list /etc/apt/sources.list.d/*.sources; do
    [ -f "$file" ] || continue
    if ! grep -Eq 'https?://[[:alnum:].-]*(archive\.ubuntu\.com|security\.ubuntu\.com|ports\.ubuntu\.com)' "$file"; then
      continue
    fi
    if ! sudo sed -i -E \
      -e "s#https?://([[:alnum:].-]+\.)?security\.ubuntu\.com(/ubuntu-ports|/ubuntu)?/?#${SECURITY_BASE}#g" \
      -e "s#https?://([[:alnum:].-]+\.)?(ec2\.archive\.ubuntu\.com|azure\.archive\.ubuntu\.com|archive\.ubuntu\.com|ports\.ubuntu\.com)(/ubuntu-ports|/ubuntu)?/?#${ARCHIVE_BASE}#g" \
      "$file"; then
      echo "::error::failed to rewrite apt sources in ${file}" >&2
      exit 1
    fi
    found=1
    echo "rewrote apt sources in ${file}"
  done
  if [ "$found" -eq 0 ]; then
    echo "::error::no Ubuntu archive sources found to rewrite" >&2
    exit 1
  fi
}

# Writes a complete deb822 source definition because rewriting an empty file
# cannot recover it. Fails loudly when the codename is unavailable or the file
# cannot be installed.
provision_ubuntu_sources() {
  local codename target tmp
  if [ ! -r /etc/os-release ]; then
    echo "::error::cannot provision fallback apt sources: /etc/os-release is not readable" >&2
    exit 1
  fi
  codename="$(. /etc/os-release; printf '%s' "${VERSION_CODENAME:-}")"
  if [ -z "$codename" ]; then
    echo "::error::cannot provision fallback apt sources: VERSION_CODENAME is missing from /etc/os-release" >&2
    exit 1
  fi
  canonical_mirror_bases
  echo "::warning::No active apt sources found (runner-images #15501); provisioning fallback Ubuntu deb822 ubuntu.sources..."
  target=/etc/apt/sources.list.d/ubuntu.sources
  tmp="$(mktemp)"
  if [ "$ARCHIVE_BASE" = "$SECURITY_BASE" ]; then
    cat >"$tmp" <<EOF
Types: deb
URIs: ${ARCHIVE_BASE}
Suites: ${codename} ${codename}-updates ${codename}-security
Components: main universe
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
EOF
  else
    cat >"$tmp" <<EOF
Types: deb
URIs: ${ARCHIVE_BASE}
Suites: ${codename} ${codename}-updates
Components: main universe
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg

Types: deb
URIs: ${SECURITY_BASE}
Suites: ${codename}-security
Components: main universe
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
EOF
  fi
  if ! sudo install -m 0644 "$tmp" "$target"; then
    rm -f "$tmp"
    echo "::error::failed to install fallback apt source at ${target}" >&2
    exit 1
  fi
  rm -f "$tmp"
  echo "provisioned ${target} for ${codename}"
}

# Last-resort rewrite to the HTTPS kernel.org mirror. Covers every host the
# canonical pass uses, including the separate -security host on amd64.
switch_to_kernel_mirror() {
  local base="https://mirrors.edge.kernel.org/ubuntu/"
  if [ "$(dpkg --print-architecture)" = "arm64" ]; then
    base="https://mirrors.edge.kernel.org/ubuntu-ports/"
  fi
  echo "apt sources -> ${base}"
  local file found=0
  for file in /etc/apt/sources.list /etc/apt/sources.list.d/*.list /etc/apt/sources.list.d/*.sources; do
    [ -f "$file" ] || continue
    if ! grep -Eq 'https?://[[:alnum:].-]*(archive\.ubuntu\.com|security\.ubuntu\.com|ports\.ubuntu\.com)' "$file"; then
      continue
    fi
    if ! sudo sed -i -E "s#https?://([[:alnum:].-]+\.)?(ec2\.archive\.ubuntu\.com|azure\.archive\.ubuntu\.com|archive\.ubuntu\.com|security\.ubuntu\.com|ports\.ubuntu\.com)(/ubuntu-ports|/ubuntu)?/?#${base}#g" "$file"; then
      echo "::error::failed to rewrite apt sources in ${file}" >&2
      exit 1
    fi
    found=1
    echo "rewrote apt sources in ${file}"
  done
  if [ "$found" -eq 0 ]; then
    echo "::error::no Ubuntu apt sources file found to rewrite for the kernel.org mirror" >&2
    exit 1
  fi
}

if ! (apt_update 30s && apt_install 90s "${PACKAGES[@]}"); then
  echo "::warning::apt-get update/install failed or timed out on the runner's Ubuntu mirror; switching to canonical Ubuntu mirrors and retrying..."
  if apt_sources_active; then
    switch_to_canonical_mirrors
  else
    provision_ubuntu_sources
  fi
  if ! (apt_update 90s && apt_install 300s "${PACKAGES[@]}"); then
    echo "::warning::apt-get failed on canonical Ubuntu mirrors; switching to the kernel.org HTTPS mirror and retrying once..."
    switch_to_kernel_mirror
    if ! (apt_update 90s && apt_install 300s "${PACKAGES[@]}"); then
      echo "::error::apt-get failed after canonical Ubuntu and kernel.org mirror failover; see the log above" >&2
      exit 1
    fi
  fi
fi
