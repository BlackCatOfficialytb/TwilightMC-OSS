#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT_DIR="${1:-./release_artifacts}"
SITE_DIR="${2:-./repo_out}"
PKG_DIR="$SITE_DIR/packages"
REPO_URL="${REPO_URL:-https://blackcatofficialytb.github.io/TwilightMC-OSS/web/packages}"
CNAME="${PAGES_CNAME:-}"

rm -rf "$PKG_DIR"
mkdir -p "$PKG_DIR/deb/pool/main" "$PKG_DIR/rpm" "$PKG_DIR/keyring"

GPG_ARGS=()
CAN_SIGN=0
if [ -n "${PKG_GPG_KEY_ID:-}" ] && gpg --batch --list-secret-keys "$PKG_GPG_KEY_ID" >/dev/null 2>&1; then
  CAN_SIGN=1
  gpg --armor --export "$PKG_GPG_KEY_ID" > "$PKG_DIR/keyring/pubkey.gpg" || true
  GPG_ARGS=(--batch --yes --pinentry-mode loopback --no-tty --default-key "$PKG_GPG_KEY_ID")
  if [ -n "${PKG_GPG_PASSPHRASE:-}" ]; then
    GPG_ARGS+=(--passphrase "$PKG_GPG_PASSPHRASE")
  fi
else
  echo "warning: GPG signing key unavailable; publishing unsigned repository metadata"
fi

detect_channel_file() {
  local base
  base="$(basename "$1")"
  case "$base" in
    *twilightmc-snapshot*|*snapshot*) echo snapshot; return ;;
    *twilightmc-beta*|*beta*) echo beta; return ;;
    *twilightmc-alpha*|*alpha*) echo alpha; return ;;
    *twilightmc-stable*) echo stable; return ;;
  esac
  # Tauri/naming patterns: v0.8.0b1 => beta, v0.8.0a1 => alpha, plain vX.Y.Z => stable
  if [[ "$base" =~ v[0-9]+\.[0-9]+\.[0-9]+b[0-9]+ ]]; then echo beta; return; fi
  if [[ "$base" =~ v[0-9]+\.[0-9]+\.[0-9]+a[0-9]+ ]]; then echo alpha; return; fi
  if [[ "$base" =~ v[0-9]+\.[0-9]+\.[0-9]+- ]] || [[ "$base" =~ [0-9]{8} ]]; then echo snapshot; return; fi
  echo stable
}

CHANNELS=(stable beta alpha snapshot)
SUITE="twilightmc"

mkdir -p "$PKG_DIR/deb/pool/${SUITE}/main" \
  "$PKG_DIR/deb/dists/${SUITE}/main/binary-amd64" \
  "$PKG_DIR/deb/dists/${SUITE}/main/binary-arm64"
for ch in "${CHANNELS[@]}"; do
  mkdir -p "$PKG_DIR/rpm/$ch/x86_64" "$PKG_DIR/rpm/$ch/aarch64"
done

mapfile -t DEBS < <(find "$INPUT_DIR" -type f -name '*.deb' | sort)
for deb in "${DEBS[@]:-}"; do
  [ -z "$deb" ] && continue
  cp "$deb" "$PKG_DIR/deb/pool/${SUITE}/main/"
done

mkdir -p "$PKG_DIR/deb/dists/${SUITE}/main/binary-amd64" "$PKG_DIR/deb/dists/${SUITE}/main/binary-arm64"
(cd "$PKG_DIR/deb" && dpkg-scanpackages --multiversion "pool/${SUITE}/main" /dev/null > "dists/${SUITE}/main/binary-amd64/Packages")
cp "$PKG_DIR/deb/dists/${SUITE}/main/binary-amd64/Packages" "$PKG_DIR/deb/dists/${SUITE}/main/binary-arm64/Packages"
gzip -kf "$PKG_DIR/deb/dists/${SUITE}/main/binary-amd64/Packages"
gzip -kf "$PKG_DIR/deb/dists/${SUITE}/main/binary-arm64/Packages"
cat > "$PKG_DIR/deb/dists/${SUITE}/Release" <<REL
Origin: TwilightMC
Label: TwilightMC Repository
Suite: ${SUITE}
Codename: ${SUITE}
Architectures: amd64 arm64
Components: main
Description: Official APT repository for TwilightMC
REL
(cd "$PKG_DIR/deb/dists/${SUITE}" && apt-ftparchive release . >> Release)
if [ "$CAN_SIGN" = "1" ]; then
  gpg "${GPG_ARGS[@]}" -abs -o "$PKG_DIR/deb/dists/${SUITE}/Release.gpg" "$PKG_DIR/deb/dists/${SUITE}/Release"
  gpg "${GPG_ARGS[@]}" --clearsign -o "$PKG_DIR/deb/dists/${SUITE}/InRelease" "$PKG_DIR/deb/dists/${SUITE}/Release"
fi

for arch in x86_64 aarch64; do
  mapfile -t RPMS < <(find "$INPUT_DIR" -type f \( -name "*${arch}*.rpm" -o -name '*noarch*.rpm' \) | sort -u)
  for rpmf in "${RPMS[@]:-}"; do
    [ -z "$rpmf" ] && continue
    ch="$(detect_channel_file "$rpmf")"
    cp "$rpmf" "$PKG_DIR/rpm/$ch/$arch/"
  done
done

for ch in "${CHANNELS[@]}"; do
  for arch in x86_64 aarch64; do
    dir="$PKG_DIR/rpm/$ch/$arch"
    if [ "$CAN_SIGN" = "1" ]; then
      find "$dir" -maxdepth 1 -name '*.rpm' -exec rpm --define "_gpg_name $PKG_GPG_KEY_ID" --addsign {} + || true
    fi
    createrepo_c "$dir"
    if [ "$CAN_SIGN" = "1" ] && [ -f "$dir/repodata/repomd.xml" ]; then
      gpg "${GPG_ARGS[@]}" -abs -o "$dir/repodata/repomd.xml.asc" "$dir/repodata/repomd.xml"
    fi
  done
done

if [ -n "$CNAME" ]; then
  printf '%s\n' "$CNAME" > "$SITE_DIR/CNAME"
fi

# The repository page is a maintained template; only the absolute base URL is filled in.
sed "s|\${REPO_URL}|${REPO_URL}|g" "$SCRIPT_DIR/index.html" > "$PKG_DIR/index.html"

echo "Repository output ready in ${PKG_DIR}"
