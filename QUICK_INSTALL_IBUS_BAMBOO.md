# 🚀 IBus Bamboo Quick Install Guide

## One-Command Installation (Copy & Paste)

```bash
sudo apt update && sudo apt install -y git golang-go libgtk-3-dev libayatana-appindicator3-dev libx11-dev libxtst-dev make ibus && git clone https://github.com/BambooEngine/ibus-bamboo.git && cd ibus-bamboo && make build && sudo make install PREFIX=/usr && pkill -f ibus && sleep 2 && ibus-daemon -drx && sleep 3 && gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'BambooUs')]"
```

## Step-by-Step (If above fails)

1. **Install dependencies:**
```bash
sudo apt update
sudo apt install -y git golang-go libgtk-3-dev libayatana-appindicator3-dev libx11-dev libxtst-dev make ibus
```

2. **Download and build:**
```bash
git clone https://github.com/BambooEngine/ibus-bamboo.git
cd ibus-bamboo
make build
```

3. **Install:**
```bash
sudo make install PREFIX=/usr
```

4. **Configure:**
```bash
pkill -f ibus
ibus-daemon -drx
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'us'), ('ibus', 'BambooUs')]"
```

## How to Use

- **Switch input methods:** `Super + Space`
- **Toggle Vietnamese mode:** `Shift + ~`
- **Test:** Type `xin chao` → should become `xin chào`

## Troubleshooting

**If it doesn't work:**
```bash
pkill -f ibus && ibus-daemon -drx
ibus engine BambooUs
```

**Check if installed:**
```bash
ibus list-engine | grep -i bamboo
```

## Vietnamese Typing Examples
- `xin chao` → xin chào
- `tieng viet` → tiếng việt  
- `cam on` → cảm ơn

---
✅ **Done!** You can now type Vietnamese on your Ubuntu system.
