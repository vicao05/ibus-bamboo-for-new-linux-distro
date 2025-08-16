#!/bin/bash

# IBus Bamboo Installation Script
# Run this script after reinstalling Ubuntu to restore ibus-bamboo

set -e

echo "=== IBus Bamboo Installation Script ==="
echo "This script will install ibus-bamboo from source"
echo

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    echo "Please don't run this script as root (without sudo)"
    echo "The script will ask for sudo when needed"
    exit 1
fi

# Install dependencies
echo "1. Installing build dependencies..."
sudo apt update
sudo apt install -y git golang-go libgtk-3-dev libayatana-appindicator3-dev libx11-dev libxtst-dev make ibus

echo "2. Cloning ibus-bamboo source code..."
cd ~
if [ -d "ibus-bamboo" ]; then
    echo "Directory ibus-bamboo already exists, removing it..."
    rm -rf ibus-bamboo
fi
git clone https://github.com/BambooEngine/ibus-bamboo.git

echo "3. Building ibus-bamboo..."
cd ibus-bamboo
make build

echo "4. Installing ibus-bamboo..."
sudo make install PREFIX=/usr

echo "5. Restarting ibus daemon..."
pkill -f ibus 2>/dev/null || true
sleep 2
ibus-daemon -drx

echo "6. Configuring input sources..."
sleep 3
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'BambooUs')]"

echo
echo "=== Installation Complete! ==="
echo
echo "How to use:"
echo "- Press Super + Space to switch between input methods"
echo "- Press Shift + ~ to toggle Vietnamese typing mode"
echo "- Open ibus-setup for more configuration options"
echo
echo "Test Vietnamese typing: xin chao, tieng viet"
echo
