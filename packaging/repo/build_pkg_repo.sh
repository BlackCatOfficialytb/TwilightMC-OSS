mkdir -p packaging/repo
cat > packaging/repo/build_pkg_repo.sh << 'EOF'
#!/usr/bin/env bash
set -euo pipefail

INPUT_DIR="${1:-./release_artifacts}"
OUTPUT_DIR="${2:-./repo_out}"
GPG_KEY_ID="${PKG_GPG_KEY_ID:-}"

echo "==> Building static package repository for Cloudflare Pages in ${OUTPUT_DIR}..."
rm -rf "${OUTPUT_DIR}"
mkdir -p "${OUTPUT_DIR}/keyring" "${OUTPUT_DIR}/twilightmc/deb" "${OUTPUT_DIR}/twilightmc/rpm"

# 1. Copy public keyring nếu có
if [ -f "./pubkey.gpg" ]; then
    cp ./pubkey.gpg "${OUTPUT_DIR}/keyring/pubkey.gpg"
else
    touch "${OUTPUT_DIR}/keyring/pubkey.gpg"
fi

# 2. Xử lý gói APT (.deb)
DEB_DIR="${OUTPUT_DIR}/twilightmc/deb"
for suite in stable beta alpha snapshot; do
    SUITE_DIR="${DEB_DIR}/dists/${suite}/main"
    mkdir -p "${SUITE_DIR}/binary-amd64" "${SUITE_DIR}/binary-arm64"
    
    POOL_DIR="${DEB_DIR}/pool/${suite}/main"
    mkdir -p "${POOL_DIR}"
    find "${INPUT_DIR}" -type f \( -name "*_${suite}_*.deb" -o -name "*.deb" \) 2>/dev/null | while read -r deb; do
        cp "$deb" "${POOL_DIR}/"
    done
done

cd "${DEB_DIR}"
for suite in dists/*; do
    if [ -d "$suite" ]; then
        SUITE_NAME=$(basename "$suite")
        POOL_PATH="../../../pool/${SUITE_NAME}/main"
        
        for arch in amd64 arm64; do
            ARCH_DIR="dists/${SUITE_NAME}/main/binary-${arch}"
            mkdir -p "${ARCH_DIR}"
            if [ -n "$(ls -A ../../../pool/${SUITE_NAME}/main 2>/dev/null)" ]; then
                dpkg-scanpackages --arch "${arch}" "${POOL_PATH}" > "${ARCH_DIR}/Packages"
                gzip -9nc "${ARCH_DIR}/Packages" > "${ARCH_DIR}/Packages.gz"
            else
                touch "${ARCH_DIR}/Packages"
                gzip -9nc "${ARCH_DIR}/Packages" > "${ARCH_DIR}/Packages.gz"
            fi
        done
        
        RELEASE_FILE="dists/${SUITE_NAME}/Release"
        cat > "${RELEASE_FILE}" <<REL
Origin: TwilightMC
Label: TwilightMC Repository
Suite: ${SUITE_NAME}
Codename: ${SUITE_NAME}
Architectures: amd64 arm64
Components: main
Description: Official APT repository for TwilightMC (${SUITE_NAME})
REL
        apt-ftparchive release "dists/${SUITE_NAME}" >> "${RELEASE_FILE}"
        
        if [ -n "${GPG_KEY_ID}" ]; then
            gpg --default-key "${GPG_KEY_ID}" --armor --detach-sign -o "dists/${SUITE_NAME}/Release.gpg" "${RELEASE_FILE}"
            gpg --default-key "${GPG_KEY_ID}" --clear-sign -o "dists/${SUITE_NAME}/InRelease" "${RELEASE_FILE}"
        fi
    done
done
cd - > /dev/null

# 3. Xử lý gói RPM (.rpm)
RPM_DIR="${OUTPUT_DIR}/twilightmc/rpm"
mkdir -p "${RPM_DIR}/x86_64" "${RPM_DIR}/aarch64"

find "${INPUT_DIR}" -type f -name "*.rpm" 2>/dev/null | while read -r rpm; do
    if [[ "$rpm" == *"-aarch64"* ]] || [[ "$rpm" == *"-arm64"* ]]; then
        cp "$rpm" "${RPM_DIR}/aarch64/"
    else
        cp "$rpm" "${RPM_DIR}/x86_64/"
    fi
done

for arch_dir in x86_64 aarch64; do
    if [ -d "${RPM_DIR}/${arch_dir}" ] && [ "$(ls -A "${RPM_DIR}/${arch_dir}" 2>/dev/null)" ]; then
        if [ -n "${GPG_KEY_ID}" ]; then
            rpm --addsign "${RPM_DIR}/${arch_dir}"/*.rpm 2>/dev/null || true
        fi
        createrepo_c --update "${RPM_DIR}/${arch_dir}"
    fi
done

# 4. Sinh trang index.html đẹp mắt (Dark mode)
cat > "${OUTPUT_DIR}/index.html" << 'HTML'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TwilightMC Package Repository</title>
    <style>
        body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; max-width: 840px; margin: 40px auto; padding: 0 20px; color: #cdd6f4; background: #11111b; }
        h1 { color: #f5c2e7; }
        h2 { border-bottom: 1px solid #313244; padding-bottom: 8px; margin-top: 40px; color: #89b4fa; }
        pre { background: #181825; color: #a6e3a1; padding: 15px; border-radius: 8px; overflow-x: auto; border: 1px solid #313244; }
        code { font-family: Consolas, Monaco, monospace; }
        a { color: #89b4fa; text-decoration: none; }
        a:hover { text-decoration: underline; }
    s style>
</head>
<body>
    <h1>TwilightMC Package Repository</h1>
    <p>Official software repository for Debian, Ubuntu, Fedora, and RHEL.</p>
    
    <h2>1. Shared GPG Key</h2>
    <pre><code>curl -fsSL https://repo.blackcatofficial.dpdns.org/keyring/pubkey.gpg | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/twilightmc.gpg</code></pre>

    <h2>2. Debian / Ubuntu (APT)</h2>
    <pre><code>echo "deb [signed-by=/etc/apt/trusted.gpg.d/twilightmc.gpg] https://repo.blackcatofficial.dpdns.org/twilightmc/deb stable main" | sudo tee /etc/apt/sources.list.d/twilightmc.list
sudo apt update
sudo apt install twilight-ui</code></pre>

    <h2>3. Fedora / RHEL / AlmaLinux (RPM / DNF)</h2>
    <pre><code>sudo tee /etc/yum.repos.d/twilightmc.repo << 'REPO'
[twilightmc]
name=TwilightMC Repository
baseurl=https://repo.blackcatofficial.dpdns.org/twilightmc/rpm/x86_64
enabled=1
gpgcheck=1
repo_gpgcheck=1
gpgkey=https://repo.blackcatofficial.dpdns.org/keyring/pubkey.gpg
REPO
sudo dnf install twilight-ui</code></pre>
</body>
</html>
HTML

echo "==> Repository output ready in ${OUTPUT_DIR}!"
EOF
chmod +x packaging/repo/build_pkg_repo.sh