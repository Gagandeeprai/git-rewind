#!/usr/bin/env bash
set -e

# Install ttyd (required by vhs for terminal rendering)
if ! command -v ttyd &>/dev/null; then
    curl -sLo /usr/local/bin/ttyd https://github.com/tsl0922/ttyd/releases/latest/download/ttyd.x86_64
    chmod +x /usr/local/bin/ttyd
fi

# Get vhs latest version tag
VHS_VERSION=$(curl -s https://api.github.com/repos/charmbracelet/vhs/releases/latest | python3 -c "import sys,json; print(json.load(sys.stdin)['tag_name'].lstrip('v'))")
echo "Installing vhs v${VHS_VERSION}..."

curl -sLo /tmp/vhs.tar.gz "https://github.com/charmbracelet/vhs/releases/download/v${VHS_VERSION}/vhs_${VHS_VERSION}_Linux_x86_64.tar.gz"
tar xzf /tmp/vhs.tar.gz -C /tmp
sudo mv /tmp/vhs /usr/local/bin/vhs
vhs --version
echo "vhs installed OK"
