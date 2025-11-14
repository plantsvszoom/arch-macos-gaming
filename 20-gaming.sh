#!/bin/bash
set -e
echo "Installing gaming stack..."
sudo pacman -S --needed steam lutris wine-staging gamemode mangohud \
    lib32-pipewire pipewire-pulse
yay -S heroic-games-launcher-bin proton-ge-custom-bin --noconfirm
sudo systemctl enable --now gamemoded
echo "Gaming stack ready."
