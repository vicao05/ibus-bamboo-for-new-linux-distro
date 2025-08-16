#!/bin/bash

# IBus Bamboo Installation from Backup
# Use this if you have backed up the working installation

set -e

BACKUP_DIR="$(dirname "$0")"
echo "=== IBus Bamboo Installation from Backup ==="
echo "Installing from backup directory: $BACKUP_DIR"
echo

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    echo "Please don't run this script as root (without sudo)"
    echo "The script will ask for sudo when needed"
    exit 1
fi

# Check if backup files exist
if [ ! -d "$BACKUP_DIR/usr-lib-ibus-bamboo" ] || [ ! -f "$BACKUP_DIR/bamboo-component.xml" ]; then
    echo "ERROR: Backup files not found!"
    echo "Please make sure you have the backup files:"
    echo "- usr-lib-ibus-bamboo/"
    echo "- usr-share-ibus-bamboo/"
    echo "- bamboo-component.xml"
    exit 1
fi

# Install ibus if not present
echo "1. Installing ibus..."
sudo apt update
sudo apt install -y ibus

echo "2. Restoring ibus-bamboo from backup..."

# Create directories
sudo mkdir -p /usr/lib/ibus-bamboo
sudo mkdir -p /usr/share/ibus-bamboo
sudo mkdir -p /usr/share/ibus/component

# Copy files
sudo cp -r "$BACKUP_DIR/usr-lib-ibus-bamboo"/* /usr/lib/ibus-bamboo/
sudo cp -r "$BACKUP_DIR/usr-share-ibus-bamboo"/* /usr/share/ibus-bamboo/
sudo cp "$BACKUP_DIR/bamboo-component.xml" /usr/share/ibus/component/bamboo.xml

# Set proper permissions
sudo chmod +x /usr/lib/ibus-bamboo/ibus-engine-bamboo

echo "3. Restarting ibus daemon..."
pkill -f ibus 2>/dev/null || true
sleep 2
ibus-daemon -drx

echo "4. Configuring input sources..."
sleep 3
if [ -f "$BACKUP_DIR/gnome-input-sources.txt" ]; then
    INPUT_SOURCES=$(cat "$BACKUP_DIR/gnome-input-sources.txt")
    gsettings set org.gnome.desktop.input-sources sources "$INPUT_SOURCES"
else
    gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'BambooUs')]"
fi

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
