#!/bin/bash
set -e
echo "Installing daily driver apps..."
sudo pacman -S --needed libreoffice-fresh obsidian zathura texlive-most \
    code pipewire pipewire-alsa pipewire-pulse solaar
flatpak install flathub com.spotify.Client us.zoom.Zoom -y
sudo systemctl --user enable --now pipewire pipewire-pulse
echo "Daily driver apps installed."
