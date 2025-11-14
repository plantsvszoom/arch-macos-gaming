#!/bin/bash
set -e
echo "Installing GNOME + macOS theme..."
sudo pacman -S --needed gnome gdm gnome-themes-extra sassc gtk-engine-murrine
yay -S whitesur-gtk-theme whitesur-icon-theme whitesur-cursor-theme-git \
    gnome-shell-extension-dash-to-dock --noconfirm

# Apply theme
gsettings set org.gnome.desktop.interface gtk-theme "WhiteSur-Dark"
gsettings set org.gnome.desktop.interface icon-theme "WhiteSur"
gsettings set org.gnome.shell.extensions.user-theme name "WhiteSur-Dark"
gsettings set org.gnome.shell.extensions.dash-to-dock dock-position BOTTOM
gsettings set org.gnome.desktop.wm.preferences button-layout 'close,minimize,maximize:'

sudo systemctl enable gdm
echo "GNOME macOS theme applied."
