#!/usr/bin/env bash
set -oue pipefail

git clone https://github.com/frostplexx/sunshine_virt_display /tmp/sunshine_virt_display
cd /tmp/sunshine_virt_display
sed -i -e 's|INSTALL_DIR=/opt/sunshine-vd|INSTALL_DIR=/var/opt/sunshine-vd|' -e 's/^systemctl /# systemctl /g' install.sh
bash ./install.sh
