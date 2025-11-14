#!/bin/bash
set -e
echo "Setting up Logitech G Pro..."
sudo pacman -S --needed solaar piper openrgb
solaar &> /dev/null &
piper &> /dev/null &
echo "G Pro setup complete."
