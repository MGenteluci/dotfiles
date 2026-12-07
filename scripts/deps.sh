#!/usr/bin/env bash
set -euo pipefall

apt_packages=(
    ca-certificates curl gnupg git wget build-essential
    xclip i3 flameshot duns
)

snap_packages=(
    firefox teams-for-linux yq keepassxc
)

snap_classic_packages=(
    intellij-idea-community
)

sudo apt install "${apt_packages[@]}" -y
sudo snap install "${snap_packages[@]}"

for package in "${snap_classic_packages[@]}"; do
    sudo snap install "$package" --classic
done
