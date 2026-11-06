echo "[TASK 1] Ensure to configure environment for Cilium CLI"
CILIUM_CLI_VERSION=$(curl -s https://raw.githubusercontent.com/cilium/cilium-cli/main/stable.txt)
CLI_ARCH=amd64
echo "[TASK 2] Install Cilium CLI"
if [ "$(uname -m)" = "aarch64" ]; then CLI_ARCH=arm64; fi
curl -L --fail --remote-name-all https://github.com/cilium/cilium-cli/releases/download/${CILIUM_CLI_VERSION}/cilium-linux-${CLI_ARCH}.tar.gz{,.sha256sum}
sha256sum --check cilium-linux-${CLI_ARCH}.tar.gz.sha256sum
echo "[TASK 3] Extract Cilium CLI"
sudo tar xzvfC cilium-linux-${CLI_ARCH}.tar.gz /usr/local/bin
echo "[TASK 4] Remove Cilium CLI archive"
rm -v cilium-linux-${CLI_ARCH}.tar.gz{,.sha256sum}
