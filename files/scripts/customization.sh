#!/usr/bin/env bash
set -ouex pipefail

# KDE customization
# when master reaches
#curl -sL -o /tmp/symlinks-italic.patch https://invent.kde.org/mizuki/plasma-desktop/-/commit/7534adb150f2d2c77daea9b6f7d7c08b94300079.patch
curl -sL -o /tmp/symlinks-italic.patch https://invent.kde.org/plasma/plasma-desktop/-/merge_requests/4117.patch
cat /tmp/symlinks-italic.patch
patch -p4 -i /tmp/symlinks-italic.patch -d /usr/share/plasma/plasmoids/org.kde.desktopcontainment

curl -sL -o /tmp/lockscreen-blur-toggle.patch https://invent.kde.org/plasma/plasma-desktop/-/merge_requests/4119.patch
patch -p2 -i /tmp/lockscreen-blur-toggle.patch -d /usr/share/plasma/shells/org.kde.plasma.desktop

# Miscellaneous
grep -qF defaultyes=True /etc/dnf/dnf.conf || printf '%s\n' defaultyes=True >> /etc/dnf/dnf.conf
