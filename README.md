# 🇻🇳 IBus Bamboo for New Linux Distributions

This repository contains a working backup and installation guide for **IBus Bamboo Vietnamese input method** that works reliably on newer Linux distributions, especially **Ubuntu 25.04** and similar systems where the standard PPA installation may crash.

## 🚨 Problem Solved

The official PPA version of ibus-bamboo (`ppa:bamboo-engine/ibus-bamboo`) causes segmentation faults on Ubuntu 25.04 and newer distributions. This repository provides:

✅ **Working installation from source**  
✅ **Pre-built backup files** for quick restore  
✅ **Automated installation scripts**  
✅ **Comprehensive troubleshooting guide**  

## 🚀 Quick Installation

### Method 1: One-Command Install (Recommended)

```bash
curl -sSL https://raw.githubusercontent.com/vicao05/ibus-bamboo-for-new-linux-distro/main/install-ibus-bamboo.sh | bash
```

### Method 2: Manual Installation

```bash
git clone https://github.com/vicao05/ibus-bamboo-for-new-linux-distro.git
cd ibus-bamboo-for-new-linux-distro
chmod +x install-ibus-bamboo.sh
./install-ibus-bamboo.sh
```

### Method 3: From Backup (Fastest)

```bash
git clone https://github.com/vicao05/ibus-bamboo-for-new-linux-distro.git
cd ibus-bamboo-for-new-linux-distro
chmod +x install-from-backup.sh
./install-from-backup.sh
```

## 📁 Repository Contents

### 📜 **Installation Guides**
- [`IBUS_BAMBOO_INSTALLATION_TUTORIAL.md`](IBUS_BAMBOO_INSTALLATION_TUTORIAL.md) - Complete installation tutorial
- [`QUICK_INSTALL_IBUS_BAMBOO.md`](QUICK_INSTALL_IBUS_BAMBOO.md) - Quick installation reference
- [`INSTALLATION_GUIDE.md`](INSTALLATION_GUIDE.md) - Alternative installation methods

### 🛠️ **Automated Scripts**
- [`install-ibus-bamboo.sh`](install-ibus-bamboo.sh) - Build and install from source
- [`install-from-backup.sh`](install-from-backup.sh) - Install from pre-built backup

### 💾 **Backup Files**
- `usr-lib-ibus-bamboo/` - Pre-compiled binaries
- `usr-share-ibus-bamboo/` - Icons and data files  
- `bamboo-component.xml` - IBus component configuration
- `source-code/` - Complete source code backup
- `gnome-input-sources.txt` - GNOME settings backup

## 🎯 How to Use Vietnamese Input

After installation:

1. **Switch input methods:** Press `Super + Space` 
2. **Toggle Vietnamese mode:** Press `Shift + ~`
3. **Test typing:** 
   - `xin chao` → xin chào
   - `tieng viet` → tiếng việt
   - `cam on ban` → cảm ơn bạn

## 🔧 Troubleshooting

### If IBus crashes:
```bash
pkill -f ibus && ibus-daemon -drx
ibus engine BambooUs
```

### Check if installed:
```bash
ibus list-engine | grep -i bamboo
```

### Configuration GUI:
```bash
ibus-setup
```

## ✅ Tested On

- ✅ **Ubuntu 25.04** (Plucky Puffin)
- ✅ **Ubuntu 24.04** (Noble Numbat)
- ✅ **Ubuntu 22.04** (Jammy Jellyfish)
- ✅ **Pop!_OS 24.04**
- ✅ **Linux Mint 22**

## 🆚 Why This Repository?

### ❌ Official PPA Issues:
- Segmentation faults on Ubuntu 25.04+
- Compatibility issues with newer GTK/GNOME versions
- Crashes when switching input methods

### ✅ Our Solution:
- **Build from latest source** - Always compatible
- **Pre-built backups** - Quick installation
- **Automated scripts** - One-command setup
- **Comprehensive guides** - Easy troubleshooting

## 🚀 Vietnamese Typing Shortcuts

### Basic diacritics:
- **à, á, ả, ã, ạ** = `a` + `f, s, r, x, j`
- **ă, ằ, ắ, ẳ, ẵ, ặ** = `a` + `w` then `f, s, r, x, j`
- **â, ầ, ấ, ẩ, ẫ, ậ** = `a` + `a` then `f, s, r, x, j`
- **đ** = `d` + `d`

Similar patterns apply to `e, i, o, u, y`.

## 🤝 Contributing

Found issues or improvements? Please:
1. Open an [Issue](https://github.com/vicao05/ibus-bamboo-for-new-linux-distro/issues)
2. Submit a [Pull Request](https://github.com/vicao05/ibus-bamboo-for-new-linux-distro/pulls)
3. Test on other distributions

## 📞 Support

Need help? Check our guides:
1. [Complete Tutorial](IBUS_BAMBOO_INSTALLATION_TUTORIAL.md)
2. [Quick Guide](QUICK_INSTALL_IBUS_BAMBOO.md)
3. [Troubleshooting Section](INSTALLATION_GUIDE.md#troubleshooting)

## ⭐ Credits

- **Original IBus Bamboo:** [BambooEngine/ibus-bamboo](https://github.com/BambooEngine/ibus-bamboo)
- **Ubuntu 25.04 compatibility fixes** and backup creation by this repository
- **Automated installation scripts** for hassle-free setup

## 📄 License

This repository follows the same license as the original IBus Bamboo project. Installation scripts and guides are provided under MIT License.

---

🎉 **Enjoy typing Vietnamese on your Linux system!** 🇻🇳
# Last updated: Sat Aug 16 04:29:34 PM +07 2025
