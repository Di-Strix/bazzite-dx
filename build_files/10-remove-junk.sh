#!/usr/bin/env bash
set -euo pipefail

trap '[[ $BASH_COMMAND != echo* ]] && [[ $BASH_COMMAND != log* ]] && echo "+ $BASH_COMMAND"' DEBUG

dnf5 remove -y \
	code \
    mesa-libOpenCL \
    "rom-properties-*" \
    krunner-bazaar \
    tesseract-devel \
    "tesseract-langpack-*" \
    plasma-oxygen \
    kf6-oxygen-icons \
    oxygen-icon-theme

sed -i -E "s/'com\.gerbilsoft\.rom-properties\.rp-config\.desktop'(, *)?//" /etc/dconf/db/distro.d/01-bazzite-desktop-silverblue-folders
sed -i -E "s/'bbrew\.desktop'(, *)?//" /etc/dconf/db/distro.d/01-bazzite-desktop-silverblue-folders

rm -f \
    /usr/share/ublue-os/user-setup.hooks.d/11-vscode-extensions.sh \
    /etc/skel/.config/Code/User/settings.json
rmdir -p --ignore-fail-on-non-empty /etc/skel/.config/Code/User 2>/dev/null || true

# vscode
rm -f /usr/share/ublue-os/user-setup.hooks.d/11-vscode-extensions.sh

# bbrew
rm -f /usr/bin/bbrew-helper \
    /usr/share/applications/bbrew.desktop

sed -i "/bbrew/d" /usr/share/ublue-os/homebrew/bazzite-cli.Brewfile

# bazaar
rm -f /usr/share/ublue-os/bazaar/hooks.py \
    /usr/share/ublue-os/bazaar/main.yaml \
    /usr/share/ublue-os/bazaar/blocklist-dx.yaml 


