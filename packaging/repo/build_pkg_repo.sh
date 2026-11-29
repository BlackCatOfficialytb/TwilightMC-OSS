#!/usr/bin/env bash
set -euo pipefail

INPUT_DIR="${1:-./release_artifacts}"
SITE_DIR="${2:-./repo_out}"
PKG_DIR="$SITE_DIR/packages"
REPO_URL="${REPO_URL:-https://blackcatofficialytb.github.io/TwilightMC-OSS/packages}"
CNAME="${PAGES_CNAME:-}"

rm -rf "$PKG_DIR"
mkdir -p "$PKG_DIR/apt/pool/main" "$PKG_DIR/rpm" "$PKG_DIR/keyring"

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

mapfile -t DEBS < <(find "$INPUT_DIR" -type f -name '*.deb' | sort)
if [ ${#DEBS[@]} -gt 0 ]; then
  cp "${DEBS[@]}" "$PKG_DIR/apt/pool/main/"
fi
mkdir -p "$PKG_DIR/apt/dists/stable/main/binary-amd64" "$PKG_DIR/apt/dists/stable/main/binary-arm64"
(cd "$PKG_DIR/apt" && dpkg-scanpackages --multiversion pool/main > dists/stable/main/binary-amd64/Packages)
cp "$PKG_DIR/apt/dists/stable/main/binary-amd64/Packages" "$PKG_DIR/apt/dists/stable/main/binary-arm64/Packages"
gzip -kf "$PKG_DIR/apt/dists/stable/main/binary-amd64/Packages"
gzip -kf "$PKG_DIR/apt/dists/stable/main/binary-arm64/Packages"
(cd "$PKG_DIR/apt/dists/stable" && apt-ftparchive \
  -o APT::FTPArchive::Release::Origin="TwilightMC" \
  -o APT::FTPArchive::Release::Label="TwilightMC" \
  -o APT::FTPArchive::Release::Suite="stable" \
  -o APT::FTPArchive::Release::Codename="stable" \
  -o APT::FTPArchive::Release::Architectures="amd64 arm64" \
  -o APT::FTPArchive::Release::Components="main" \
  release . > Release)
if [ "$CAN_SIGN" = "1" ]; then
  gpg "${GPG_ARGS[@]}" -abs -o "$PKG_DIR/apt/dists/stable/Release.gpg" "$PKG_DIR/apt/dists/stable/Release"
  gpg "${GPG_ARGS[@]}" --clearsign -o "$PKG_DIR/apt/dists/stable/InRelease" "$PKG_DIR/apt/dists/stable/Release"
fi

for arch in x86_64 aarch64; do
  mkdir -p "$PKG_DIR/rpm/$arch"
  mapfile -t RPMS < <(find "$INPUT_DIR" -type f \( -name "*${arch}*.rpm" -o -name '*noarch*.rpm' \) | sort -u)
  if [ ${#RPMS[@]} -gt 0 ]; then
    cp "${RPMS[@]}" "$PKG_DIR/rpm/$arch/"
    if [ "$CAN_SIGN" = "1" ]; then
      rpm --define "_gpg_name $PKG_GPG_KEY_ID" --addsign "$PKG_DIR/rpm/$arch"/*.rpm || true
    fi
  fi
  createrepo_c "$PKG_DIR/rpm/$arch"
  if [ "$CAN_SIGN" = "1" ] && [ -f "$PKG_DIR/rpm/$arch/repodata/repomd.xml" ]; then
    gpg "${GPG_ARGS[@]}" -abs -o "$PKG_DIR/rpm/$arch/repodata/repomd.xml.asc" "$PKG_DIR/rpm/$arch/repodata/repomd.xml"
  fi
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
    body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; max-width: 840px; margin: 40px auto; padding: 0 20px; color: #cdd6f4; background: #11111b; }
    h1 { color: #f5c2e7; }
    h2 { border-bottom: 1px solid #313244; padding-bottom: 8px; margin-top: 40px; color: #89b4fa; }
    .code-block { position: relative; }
    pre { background: #181825; color: #a6e3a1; padding: 15px 52px 15px 15px; border-radius: 8px; overflow-x: auto; border: 1px solid #313244; margin: 0; }
    code { font-family: Consolas, Monaco, monospace; }
    .copy-btn { position: absolute; top: 8px; right: 8px; padding: 4px 10px; border-radius: 6px; border: 1px solid #45475a; background: #313244; color: #cdd6f4; font: inherit; font-size: 12px; cursor: pointer; }
    .copy-btn:hover { background: #45475a; }
    .copy-btn:focus-visible { outline: 2px solid #89b4fa; outline-offset: 2px; }
    a { color: #89b4fa; text-decoration: none; }
  </style>
</head>
<body>
  <h1>TwilightMC Package Repository</h1>
  <p>Official APT/RPM repository for TwilightMC, published via GitHub Pages.</p>

  <h2>GPG key</h2>
  <div class="code-block"><button type="button" class="copy-btn" data-copy>Copy</button><pre><code>curl -fsSL ${REPO_URL}/keyring/pubkey.gpg | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/twilightmc.gpg</code></pre></div>

  <h2>Debian / Ubuntu (APT)</h2>
  <div class="code-block"><button type="button" class="copy-btn" data-copy>Copy</button><pre><code>echo "deb [signed-by=/etc/apt/trusted.gpg.d/twilightmc.gpg] ${REPO_URL}/apt stable main" | sudo tee /etc/apt/sources.list.d/twilightmc.list
sudo apt update
sudo apt install twilight-ui</code></pre></div>

  <h2>Fedora / RHEL / AlmaLinux (DNF)</h2>
  <div class="code-block"><button type="button" class="copy-btn" data-copy>Copy</button><pre><code>sudo tee /etc/yum.repos.d/twilightmc.repo &lt;&lt;'REPO'
[twilightmc]
name=TwilightMC Repository
baseurl=${REPO_URL}/rpm/\$basearch
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=${REPO_URL}/keyring/pubkey.gpg
REPO
sudo dnf install twilight-ui</code></pre></div>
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
