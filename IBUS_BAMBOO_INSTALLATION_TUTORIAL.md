# 🇻🇳 IBus Bamboo Vietnamese Input Method Installation Tutorial

## 📖 What is IBus Bamboo?
IBus Bamboo is a Vietnamese input method for Linux that allows you to type Vietnamese text with proper diacritical marks (accents). It's the most popular Vietnamese typing solution for Ubuntu/Linux.

---

## 🚀 Method 1: Quick Installation (Recommended)

### Step 1: Install Dependencies
Open terminal (`Ctrl + Alt + T`) and run:
```bash
sudo apt update
sudo apt install -y git golang-go libgtk-3-dev libayatana-appindicator3-dev libx11-dev libxtst-dev make ibus
```

### Step 2: Clone and Build
```bash
cd ~
git clone https://github.com/BambooEngine/ibus-bamboo.git
cd ibus-bamboo
make build
```

### Step 3: Install
```bash
sudo make install PREFIX=/usr
```

### Step 4: Restart IBus and Configure
```bash
pkill -f ibus
ibus-daemon -drx
sleep 3
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'BambooUs')]"
```

### Step 5: Test
- Press `Super + Space` to switch between input methods
- Press `Shift + ~` to toggle Vietnamese typing mode
- Test typing: `xin chao` → xin chào

---

## 🔄 Method 2: From Backup (If You Have Previous Installation)

### If you have backup files:

1. **Extract backup:**
```bash
tar -xzf ibus-bamboo-backup.tar.gz
cd ibus-bamboo-backup
```

2. **Run installation script:**
```bash
chmod +x install-from-backup.sh
./install-from-backup.sh
```

---

## 🛠 Method 3: PPA Installation (May Have Issues on Ubuntu 25.04)

⚠️ **Warning**: This method may cause crashes on newer Ubuntu versions. Use Method 1 instead.

```bash
sudo add-apt-repository ppa:bamboo-engine/ibus-bamboo
sudo apt update
sudo apt install ibus ibus-bamboo --install-recommends
ibus restart
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'BambooUs')]"
```

---

## 📱 How to Use IBus Bamboo

### Basic Controls:
- **Switch Input Method**: `Super + Space` (or `Ctrl + Space`)
- **Toggle Vietnamese Mode**: `Shift + ~`
- **Open Settings**: Run `ibus-setup` in terminal

### Vietnamese Typing Examples:
| Type | Output |
|------|--------|
| `xin chao` | xin chào |
| `tieng viet` | tiếng việt |
| `ban gai` | bạn gái |
| `hoc tap` | học tập |
| `cam on` | cảm ơn |

### Available Input Methods:
- **BambooUs** (Recommended) - Vietnamese with US keyboard
- **Bamboo** - Standard Vietnamese layout
- Various icon variants (Candy, Flag)

---

## 🔧 Configuration

### GUI Configuration:
```bash
ibus-setup
```
In the setup window:
1. Go to "Input Method" tab
2. Add Vietnamese engines
3. Set keyboard shortcuts

### Command Line Configuration:
```bash
# Check current input method
ibus engine

# Switch to Vietnamese
ibus engine BambooUs

# Switch to English
ibus engine xkb:us::eng

# List all available engines
ibus list-engine | grep -i bamboo
```

---

## 🐛 Troubleshooting

### Problem: IBus Bamboo crashes or doesn't work

**Solution 1: Restart IBus**
```bash
pkill -f ibus
sleep 2
ibus-daemon -drx
```

**Solution 2: Check if engines are available**
```bash
ibus list-engine | grep -i bamboo
```
If no output, reinstall using Method 1.

**Solution 3: Rebuild from source**
```bash
cd ~/ibus-bamboo
git pull
make build
sudo make install PREFIX=/usr
pkill -f ibus && ibus-daemon -drx
```

### Problem: Vietnamese typing doesn't work

**Check current engine:**
```bash
ibus engine
```

**Make sure BambooUs is active:**
```bash
ibus engine BambooUs
```

**Toggle Vietnamese mode:**
Press `Shift + ~` multiple times

### Problem: Can't switch input methods

**Check GNOME input sources:**
```bash
gsettings get org.gnome.desktop.input-sources sources
```

**Reset input sources:**
```bash
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'BambooUs')]"
```

### Problem: Installation fails

**Missing dependencies:**
```bash
sudo apt install -y build-essential golang-go libgtk-3-dev libx11-dev libxtst-dev
```

**Go version too old:**
```bash
go version
# Should be 1.18 or higher
```

**Permission issues:**
```bash
sudo chown -R $USER:$USER ~/ibus-bamboo
```

---

## 🎯 Quick Commands Reference

```bash
# Installation commands
sudo apt update && sudo apt install -y git golang-go libgtk-3-dev libayatana-appindicator3-dev libx11-dev libxtst-dev make ibus
git clone https://github.com/BambooEngine/ibus-bamboo.git && cd ibus-bamboo
make build && sudo make install PREFIX=/usr
pkill -f ibus && ibus-daemon -drx
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'BambooUs')]"

# Usage commands
ibus engine BambooUs          # Switch to Vietnamese
ibus engine xkb:us::eng       # Switch to English
ibus list-engine | grep bamboo # List bamboo engines
ibus-setup                    # Open configuration GUI

# Troubleshooting commands
pkill -f ibus && ibus-daemon -drx  # Restart ibus
ps aux | grep ibus                 # Check ibus processes
journalctl --user -f               # View logs
```

---

## 🔍 File Locations

After successful installation:
- **Binary**: `/usr/lib/ibus-bamboo/ibus-engine-bamboo`
- **Component**: `/usr/share/ibus/component/bamboo.xml`
- **Icons & Data**: `/usr/share/ibus-bamboo/`
- **Source Code**: `~/ibus-bamboo/`

---

## ✅ Verification Steps

### 1. Check IBus Status
```bash
ps aux | grep ibus
# Should show ibus-daemon running
```

### 2. Verify Bamboo Engines
```bash
ibus list-engine | grep -i bamboo
# Should show multiple Bamboo engines
```

### 3. Test Switching
```bash
ibus engine BambooUs
ibus engine
# Should output: BambooUs
```

### 4. Test Vietnamese Typing
1. Open a text editor (like gedit)
2. Press `Super + Space` to switch to Vietnamese
3. Type `xin chao` - should become `xin chào`
4. Press `Shift + ~` to toggle between English/Vietnamese mode

---

## 🎉 Success!

If you can type Vietnamese text with proper accents, congratulations! You've successfully installed IBus Bamboo.

**Remember:**
- `Super + Space` to switch input methods
- `Shift + ~` to toggle Vietnamese/English mode
- Use `ibus-setup` for advanced configuration

---

## 📞 Need Help?

If you encounter issues:
1. Try Method 1 (build from source) - it's the most reliable
2. Check the troubleshooting section above
3. Make sure all dependencies are installed
4. Restart your computer and try again

**Common typing shortcuts:**
- à, á, ả, ã, ạ = a + f, s, r, x, j
- ă, ằ, ắ, ẳ, ẵ, ặ = a + w, f, s, r, x, j
- â, ầ, ấ, ẩ, ẫ, ậ = a + a, f, s, r, x, j
- đ = d + d
- And similar for other vowels (e, i, o, u, y)

---
*Tutorial created for Ubuntu 25.04 - Last updated: August 16, 2025*
