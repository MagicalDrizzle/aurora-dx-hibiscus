#!/usr/bin/env bash
set -oue pipefail

git clone https://github.com/frostplexx/sunshine_virt_display /tmp/sunshine_virt_display
cd /tmp/sunshine_virt_display
bash ./install.sh
