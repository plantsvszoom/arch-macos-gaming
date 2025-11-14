#!/bin/bash
set -e
echo "Installing base system + NVIDIA..."
sudo pacman -Syu --noconfirm
sudo pacman -S --needed base-devel git curl nvidia nvidia-utils lib32-nvidia-utils \
    vulkan-icd-loader lib32-vulkan-icd-loader amd-ucode
echo "Base install complete. Rebooting in 10s..."
sleep 10 && reboot
