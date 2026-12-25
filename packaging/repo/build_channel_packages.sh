#!/usr/bin/env bash
set -euo pipefail

# Build channel-specific CLI/GUI .deb and .rpm packages from staged binaries.
# Args: dist_dir channel version arch gui_bin cli_bin
DIST="$1"
CHANNEL="$2"
VERSION="$3"
ARCH="$4"      # amd64|arm64
GUI_BIN="$5"
CLI_BIN="$6"

case "$CHANNEL" in
  stable)   CLI_PKG="twilightmc-stable"; GUI_PKG="twilightmc-stable-ui";;
  beta)     CLI_PKG="twilightmc-beta";   GUI_PKG="twilightmc-beta-ui";;
  alpha)    CLI_PKG="twilightmc-alpha";  GUI_PKG="twilightmc-alpha-ui";;
  snapshot) CLI_PKG="twilightmc-snapshot"; GUI_PKG="twilightmc-snapshot-ui";;
  *) echo "unknown channel: $CHANNEL" >&2; exit 1 ;;
esac

RPM_ARCH="$ARCH"
[ "$ARCH" = "amd64" ] && RPM_ARCH="x86_64"
[ "$ARCH" = "arm64" ] && RPM_ARCH="aarch64"

PKG_VERSION="${VERSION#v}"
PKG_VERSION="${PKG_VERSION//-/.}"
# Star pre-releases (vX.Y.ZpreN) use the pacman-style
# `X.Y.Z~preN` version for the deb/rpm Version fields.
if [[ "$VERSION" =~ ^v([0-9]+\.[0-9]+\.[0-9]+)pre([0-9]+)(\.[0-9]+)?$ ]]; then
  PKG_VERSION="${BASH_REMATCH[1]}~pre${BASH_REMATCH[2]}"
fi
# Release candidates (vX.Y.ZrcN) likewise use `X.Y.Z~rcN`, ranking above
# pre-releases and below Stable.
if [[ "$VERSION" =~ ^v([0-9]+\.[0-9]+\.[0-9]+)rc([0-9]+)(\.[0-9]+)?$ ]]; then
  PKG_VERSION="${BASH_REMATCH[1]}~rc${BASH_REMATCH[2]}${BASH_REMATCH[3]:-}"
fi

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

build_deb() {
  local pkg="$1" bin="$2" desc="$3" section="$4"
  local root="$WORK/deb-$pkg"
  mkdir -p "$root/DEBIAN" "$root/usr/bin" "$root/usr/share/doc/$pkg"
  install -m 0755 "$DIST/$bin" "$root/usr/bin/$bin"
  for doc in README.md VERSION.md CREDITS.md LICENSE.md LICENSE_AGPL LICENSE_APACHE; do
    [ -f "$DIST/$doc" ] && install -m 0644 "$DIST/$doc" "$root/usr/share/doc/$pkg/"
  done
  cat > "$root/DEBIAN/control" <<CTL
Package: $pkg
Version: $PKG_VERSION
Section: $section
Priority: optional
Architecture: $ARCH
Maintainer: TwilightMC OSS <https://github.com/BlackCatOfficialytb/TwilightMC-OSS>
Homepage: https://github.com/BlackCatOfficialytb/TwilightMC-OSS
Description: $desc
 TwilightMC $CHANNEL channel package.
 https://github.com/BlackCatOfficialytb/TwilightMC-OSS
CTL
  dpkg-deb --build --root-owner-group "$root" "$DIST/${pkg}_${PKG_VERSION}_${ARCH}.deb"
}

build_rpm() {
  local pkg="$1" bin="$2" desc="$3"
  local top="$WORK/rpm-$pkg"
  mkdir -p "$top"/{BUILD,RPMS,SOURCES,SPECS,BUILDROOT}
  local buildroot="$top/BUILDROOT/${pkg}-${PKG_VERSION}-1.${RPM_ARCH}"
  mkdir -p "$buildroot/usr/bin" "$buildroot/usr/share/doc/$pkg"
  install -m 0755 "$DIST/$bin" "$buildroot/usr/bin/$bin"
  for doc in README.md VERSION.md CREDITS.md LICENSE.md LICENSE_AGPL LICENSE_APACHE; do
    [ -f "$DIST/$doc" ] && install -m 0644 "$DIST/$doc" "$buildroot/usr/share/doc/$pkg/"
  done
  cat > "$top/SPECS/$pkg.spec" <<SPEC
Name: $pkg
Version: $PKG_VERSION
Release: 1
Summary: $desc
License: AGPL-3.0-only AND Apache-2.0
URL: https://github.com/BlackCatOfficialytb/TwilightMC-OSS
BuildArch: $RPM_ARCH

%description
$desc
TwilightMC $CHANNEL channel package.
https://github.com/BlackCatOfficialytb/TwilightMC-OSS

%install
mkdir -p %{buildroot}/usr/bin %{buildroot}/usr/share/doc/$pkg
install -m 0755 %{_sourcedir}/$bin %{buildroot}/usr/bin/$bin
for doc in README.md VERSION.md CREDITS.md LICENSE.md LICENSE_AGPL LICENSE_APACHE; do
  [ -f %{_sourcedir}/\$doc ] && install -m 0644 %{_sourcedir}/\$doc %{buildroot}/usr/share/doc/$pkg/
done

%files
/usr/bin/$bin
/usr/share/doc/$pkg

%changelog
* Sun Nov 29 2026 TwilightMC OSS <https://github.com/BlackCatOfficialytb/TwilightMC-OSS> - $PKG_VERSION-1
- Automated package build
SPEC
  cp "$DIST/$bin" "$top/SOURCES/"
  for doc in README.md VERSION.md CREDITS.md LICENSE.md LICENSE_AGPL LICENSE_APACHE; do
    [ -f "$DIST/$doc" ] && cp "$DIST/$doc" "$top/SOURCES/"
  done
  rpmbuild --define "_topdir $top" -bb "$top/SPECS/$pkg.spec"
  find "$top/RPMS" -name '*.rpm' -exec cp {} "$DIST/${pkg}-${PKG_VERSION}-1.${RPM_ARCH}.rpm" \;
}

build_deb "$CLI_PKG" "$CLI_BIN" "TwilightMC CLI ($CHANNEL channel)" "utils"
build_deb "$GUI_PKG" "$GUI_BIN" "TwilightMC desktop launcher and server manager ($CHANNEL channel)" "games"
if command -v rpmbuild >/dev/null 2>&1; then
  build_rpm "$CLI_PKG" "$CLI_BIN" "TwilightMC CLI ($CHANNEL channel)"
  build_rpm "$GUI_PKG" "$GUI_BIN" "TwilightMC desktop launcher and server manager ($CHANNEL channel)"
else
  echo "rpmbuild not found, skipping rpm channel packages" >&2
fi
