#!/usr/bin/env bash
set -euo pipefail

INPUT_DIR="${1:-./release_artifacts}"
SITE_DIR="${2:-./repo_out}"
PKG_DIR="$SITE_DIR/packages"
REPO_URL="${REPO_URL:-https://blackcatofficialytb.github.io/TwilightMC-OSS/packages}"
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
    *snapshot-[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]-*) echo snapshot; return ;;
    *twilightmc-snapshot*|*snapshot*) echo snapshot; return ;;
    *twilightmc-beta*|*beta*) echo beta; return ;;
    *twilightmc-alpha*|*alpha*) echo alpha; return ;;
    *twilightmc-stable*) echo stable; return ;;
  esac
  # Tauri/naming patterns: v0.8.0b1 / v0.8.0pre1 / v0.1.0rc1 => beta,
  # v0.8.0a1 => alpha, plain vX.Y.Z => stable
  if [[ "$base" =~ v[0-9]+\.[0-9]+\.[0-9]+b[0-9]+ ]]; then echo beta; return; fi
  if [[ "$base" =~ v[0-9]+\.[0-9]+\.[0-9]+(pre|rc)[0-9]+ ]]; then echo beta; return; fi
  if [[ "$base" =~ v[0-9]+\.[0-9]+\.[0-9]+a[0-9]+ ]]; then echo alpha; return; fi
  if [[ "$base" =~ snapshot-[0-9]{8}-[0-9a-f]+ ]]; then echo snapshot; return; fi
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
Acquire-By-Hash: yes
Description: Official APT repository for TwilightMC
REL
(cd "$PKG_DIR/deb/dists/${SUITE}" && apt-ftparchive release . >> Release)
if [ "$CAN_SIGN" = "1" ]; then
  gpg "${GPG_ARGS[@]}" -abs -o "$PKG_DIR/deb/dists/${SUITE}/Release.gpg" "$PKG_DIR/deb/dists/${SUITE}/Release"
  gpg "${GPG_ARGS[@]}" --clearsign -o "$PKG_DIR/deb/dists/${SUITE}/InRelease" "$PKG_DIR/deb/dists/${SUITE}/Release"
fi

# Acquire-By-Hash: publish content-addressed copies of every index named by
# Release (SHA256 is what apt requests; SHA512 is the standard companion).
# GitHub Pages serves package files through a Fastly CDN with max-age=600,
# so right after a publish the canonical Packages/Packages.gz paths can still
# return the previous index for up to 10 minutes — apt then reports
# "Hash Sum Mismatch". A by-hash URL is new on every index change, so it is
# never served from the stale cache. Generated after Release/signatures so
# these copies are not themselves listed in Release.
for arch in amd64 arm64; do
  arch_dir="$PKG_DIR/deb/dists/${SUITE}/main/binary-$arch"
  for index in Packages Packages.gz; do
    index_file="$arch_dir/$index"
    [ -f "$index_file" ] || continue
    sha256="$(sha256sum "$index_file" | awk '{print $1}')"
    sha512="$(sha512sum "$index_file" | awk '{print $1}')"
    mkdir -p "$arch_dir/by-hash/SHA256" "$arch_dir/by-hash/SHA512"
    cp "$index_file" "$arch_dir/by-hash/SHA256/$sha256"
    cp "$index_file" "$arch_dir/by-hash/SHA512/$sha512"
  done
done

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

cat > "$PKG_DIR/index.html" <<HTML
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>TwilightMC Package Repository</title>
  <style>
    body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; max-width: 920px; margin: 40px auto; padding: 0 20px; color: #cdd6f4; background: #11111b; }
    h1 { color: #f5c2e7; }
    h2 { border-bottom: 1px solid #313244; padding-bottom: 8px; margin-top: 40px; color: #89b4fa; }
    .code-block { position: relative; margin: 12px 0; }
    pre { background: #181825; color: #a6e3a1; padding: 15px 52px 15px 15px; border-radius: 8px; overflow-x: auto; border: 1px solid #313244; margin: 0; }
    code { font-family: Consolas, Monaco, monospace; }
    .copy-btn { position: absolute; top: 8px; right: 8px; padding: 4px 10px; border-radius: 6px; border: 1px solid #45475a; background: #313244; color: #cdd6f4; font: inherit; font-size: 12px; cursor: pointer; }
    .copy-btn:hover { background: #45475a; }
    .copy-btn:focus-visible { outline: 2px solid #89b4fa; outline-offset: 2px; }
    a { color: #89b4fa; text-decoration: none; }
    table { width: 100%; border-collapse: collapse; margin-top: 12px; }
    th, td { text-align: left; padding: 8px 10px; border-bottom: 1px solid #313244; vertical-align: top; }
    th { color: #a6adc8; }
    .muted { color: #a6adc8; }
  </style>
</head>
<body>
  <h1>TwilightMC Package Repository</h1>
  <p>Official DEB/RPM repository for TwilightMC, published via GitHub Pages. <a href="https://github.com/BlackCatOfficialytb/TwilightMC-OSS">Source &amp; releases</a></p>

  <h2>APT packages</h2>
  <table>
    <thead><tr><th>Suite</th><th>Component</th><th>CLI package</th><th>GUI package</th></tr></thead>
    <tbody>
      <tr><td><code>twilightmc</code></td><td><code>main</code></td><td><code>twilight</code> / channel package</td><td><code>twilight-ui</code> / channel package</td></tr>
    </tbody>
  </table>
  <p class="muted">The APT repository publishes all available TwilightMC .deb packages in one suite: <code>twilightmc main</code>.</p>

  <h2>GPG key</h2>
  <div class="code-block"><button type="button" class="copy-btn" data-copy>Copy</button><pre><code>curl -fsSL ${REPO_URL}/keyring/pubkey.gpg | sudo gpg --dearmor -o /usr/share/keyrings/twilightmc.gpg</code></pre></div>

  <h2>Debian / Ubuntu (APT)</h2>
  <div class="code-block"><button type="button" class="copy-btn" data-copy>Copy</button><pre><code>curl -fsSL ${REPO_URL}/keyring/pubkey.gpg | sudo gpg --dearmor -o /usr/share/keyrings/twilightmc.gpg
echo "deb [signed-by=/usr/share/keyrings/twilightmc.gpg] ${REPO_URL}/deb twilightmc main" | sudo tee /etc/apt/sources.list.d/twilightmc.list
sudo apt update
sudo apt install twilight-ui</code></pre></div>

  <h2>Fedora / RHEL / AlmaLinux (DNF)</h2>
  <div class="code-block"><button type="button" class="copy-btn" data-copy>Copy</button><pre><code>sudo tee /etc/yum.repos.d/twilightmc.repo &lt;&lt;'REPO'
[twilightmc-x86_64]
name=TwilightMC x86_64
baseurl=${REPO_URL}/rpm/stable/\$basearch
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=${REPO_URL}/keyring/pubkey.gpg
REPO
sudo dnf install twilightmc-stable-ui  # GUI
# sudo dnf install twilightmc-stable      # CLI</code></pre></div>
  <p class="muted">RPM packages remain published by channel and architecture under <code>${REPO_URL}/rpm/</code>.</p>
  <script>
    document.querySelectorAll('[data-copy]').forEach((btn) => {
      btn.addEventListener('click', async () => {
        const code = btn.parentElement.querySelector('code');
        const text = code ? code.innerText : '';
        try {
          await navigator.clipboard.writeText(text);
          btn.textContent = 'Copied';
        } catch {
          const area = document.createElement('textarea');
          area.value = text;
          document.body.append(area);
          area.select();
          document.execCommand('copy');
          area.remove();
          btn.textContent = 'Copied';
        }
        setTimeout(() => { btn.textContent = 'Copy'; }, 1500);
      });
    });
  </script>
</body>
</html>
HTML

echo "Repository output ready in ${PKG_DIR}"




