# Detailed Setup Guide

Complete walkthrough for setting up your Lenovo Legion 5 Gen 10 with Ubuntu 24.04.

---

## Pre-Installation

### What You Need
- Lenovo Legion 5 Gen 10 (Ryzen AI 350 + RTX 5060)
- USB drive (8GB+)
- Internet connection
- ~2 hours of time

### Create Ubuntu Server USB

**On Windows:**
1. Download [Ubuntu 24.04 Server ISO](https://ubuntu.com/download/server)
2. Download [Rufus](https://rufus.ie/)
3. Open Rufus, select USB drive
4. Select Ubuntu ISO
5. Click START

**On macOS/Linux:**
```bash
# macOS
sudo dd if=ubuntu-24.04-server.iso of=/dev/diskX bs=1m
# Replace diskX with your USB drive (check with diskutil list)

# Linux
sudo dd if=ubuntu-24.04-server.iso of=/dev/sdX bs=4M status=progress
# Replace sdX with your USB drive (check with lsblk)
```

---

## Ubuntu Installation

### 1. Boot from USB

1. Insert USB drive
2. Power on Legion 5
3. Press `F2` or `Del` repeatedly to enter BIOS
4. In Boot menu, select USB drive
5. Save and exit

### 2. Install Ubuntu Server

**Language & Keyboard:**
- Select English (or your language)
- Select your keyboard layout

**Network:**
- Configure WiFi or Ethernet
- Let it download updates

**Storage:**
- **Option 1:** Use entire disk (recommended for single-boot)
- **Option 2:** Manual partitioning (if dual-booting)

**Recommended partitions (manual):**
```
/boot/efi    512 MB    EFI System Partition
/            100 GB    ext4 (root)
/home        Remaining ext4 (home)
swap         16 GB     swap (if needed)
```

**Profile Setup:**
- Name: Your name
- Server name: legion-robotics (or any name)
- Username: your username
- Password: strong password

**SSH & Packages:**
- Skip installing OpenSSH (we'll do it later)
- Skip featured snaps
- Don't install any additional packages

**Install:**
- Wait for installation (~10 minutes)
- Reboot when prompted
- Remove USB drive

### 3. First Boot

Login with your username and password.

---

## Repository Setup

### 1. Update System

```bash
sudo apt update && sudo apt upgrade -y
```

### 2. Install Git

```bash
sudo apt install -y git
```

### 3. Clone Repository

```bash
cd ~
git clone https://github.com/YOUR_USERNAME/ubuntu-robotics-setup.git
cd ubuntu-robotics-setup
```

### 4. Make Scripts Executable

```bash
chmod +x *.sh scripts/*.sh
```

---

## Installation

### 1. Run Main Script

```bash
./install.sh
```

### 2. Choose Installation Type

**Option A: Full Installation (Recommended)**
- Press `a` and `Enter`
- Installs everything
- Go get coffee ☕ (~2 hours)

**Option B: Custom Installation**
- Press `c` and `Enter`
- Choose which modules to install
- Useful if you don't need everything

### 3. Monitor Installation

The script will:
- Show progress for each module
- Ask to continue if errors occur
- Log everything to `~/setup-YYYYMMDD-HHMMSS.log`

**Don't close the terminal!** Let it run.

### 4. Installation Breakdown

| Module | Time | What It Does |
|--------|------|--------------|
| Base System | ~15 min | Kernel, NVIDIA drivers, essentials |
| Desktop | ~10 min | Sway, GNOME, Alacritty |
| Robotics | ~15 min | ROS 2, MoveIt, Gazebo |
| AI/ML | ~45 min | CUDA, PyTorch, TensorFlow, OpenCV |
| Gaming | ~10 min | Steam, Lutris, tools |
| Development | ~15 min | VS Code, Docker, languages |
| Dotfiles | ~1 min | Configs for Sway/Waybar/Alacritty |

**Longest step:** Building OpenCV with CUDA (~30 minutes)

### 5. Reboot

When installation completes:
```bash
sudo reboot
```

---

## First Login (Sway)

### 1. Select Sway

At login screen:
1. Enter your username
2. **Before entering password**, click gear icon ⚙️
3. Select **"Sway"**
4. Enter password and login

### 2. First Sway Experience

You'll see:
- Black background
- Waybar at top (workspace numbers, time, system info)
- Empty workspace

**Don't panic!** This is normal for a minimal setup.

### 3. Open Terminal

Press: `Super + Return`

Alacritty terminal opens with Gruvbox theme.

### 4. Launch Browser

Press: `Super + D` (launches Wofi)
Type: `brave`
Press: `Enter`

### 5. Explore Keybindings

```bash
cat ~/.config/sway/keybindings.txt
```

Or keep this guide open for reference.

---

## Verification

### Run Verification Script

```bash
cd ~/ubuntu-robotics-setup
./verify.sh
```

This checks:
- ✓ NVIDIA drivers
- ✓ ROS 2 installation
- ✓ CUDA toolkit
- ✓ Virtual environments
- ✓ Desktop components
- ✓ All tools

### Manual Checks

**NVIDIA:**
```bash
nvidia-smi
# Should show RTX 5060 and driver 570+
```

**ROS 2:**
```bash
source /opt/ros/jazzy/setup.bash
ros2 --version
# Should show: ros2 doctor version 0.X.X
```

**CUDA:**
```bash
nvcc --version
# Should show: Cuda compilation tools, release 12.6
```

**PyTorch:**
```bash
torch-env
python -c "import torch; print(torch.cuda.is_available())"
# Should print: True
deactivate
```

---

## Customization

### Switch to Nord Theme

```bash
~/.config/sway/switch-theme.sh nord
```

Everything updates instantly:
- Sway colors
- Waybar
- Alacritty
- Wofi launcher
- Notifications

### Customize Sway Config

```bash
vim ~/.config/sway/config
```

After editing:
```bash
swaymsg reload
```

### Add Your Wallpaper

```bash
# Copy wallpaper to:
~/Pictures/wallpapers/your-wallpaper.jpg

# Edit Sway config:
vim ~/.config/sway/config

# Change this line:
# output * bg ~/Pictures/wallpapers/your-wallpaper.jpg fill
```

### Customize Waybar

```bash
vim ~/.config/waybar/config
vim ~/.config/waybar/style.css
```

Restart Waybar:
```bash
killall waybar && waybar &
```

---

## Common Tasks

### Build ROS 2 Package

```bash
cd ~/ros2_ws/src
ros2 pkg create my_robot --build-type ament_python
cd ~/ros2_ws
colcon build --symlink-install
source install/setup.bash
```

### Run PyTorch Script

```bash
torch-env
python my_ml_script.py
deactivate
```

### Play Steam Game

1. Press `Super + D`
2. Type "steam"
3. Install game
4. Right-click game → Properties → Launch Options
5. Add: `gamemoderun mangohud %command%`

### Docker with NVIDIA

```bash
docker run --rm --gpus all nvidia/cuda:12.6.0-base-ubuntu24.04 nvidia-smi
```

---

## Troubleshooting

### Sway Black Screen

**Cause:** Wayland session not starting

**Fix:**
```bash
# Check logs
journalctl -xe | grep sway

# Try from TTY
Ctrl+Alt+F2
sway
```

### NVIDIA Driver Issues

**Symptoms:**
- nvidia-smi fails
- Black screen
- Can't start Wayland

**Fix:**
```bash
# Reinstall driver
sudo apt purge nvidia-*
sudo apt install nvidia-driver-570
sudo reboot
```

### ROS 2 Not Sourced

**Symptoms:**
```bash
ros2
# Command not found
```

**Fix:**
```bash
# Add to .bashrc
echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc
source ~/.bashrc
```

### WiFi Not Working

**Fix:**
```bash
# Check network manager
sudo systemctl status NetworkManager

# Restart
sudo systemctl restart NetworkManager

# List available networks
nmcli device wifi list

# Connect
nmcli device wifi connect "SSID" password "PASSWORD"
```

---

## Advanced Configuration

### Enable Auto-Login (Sway)

**⚠️ Warning:** Only use on personal machines!

Edit GDM custom config:
```bash
sudo vim /etc/gdm3/custom.conf
```

Add:
```ini
[daemon]
AutomaticLoginEnable=true
AutomaticLogin=YOUR_USERNAME
```

Sway will start automatically on boot.

### Multi-Monitor Setup

Create kanshi config:
```bash
mkdir -p ~/.config/kanshi
vim ~/.config/kanshi/config
```

Example:
```
profile home {
    output eDP-1 enable mode 1920x1080 position 0,0
    output HDMI-A-1 enable mode 2560x1440 position 1920,0
}
```

### Install Additional ROS 2 Packages

```bash
sudo apt install ros-jazzy-<package-name>
```

Find packages:
```bash
apt search ros-jazzy-
```

---

## Backup & Restore

### Backup Dotfiles

```bash
cd ~
tar -czf dotfiles-backup-$(date +%Y%m%d).tar.gz \
    .config/sway \
    .config/waybar \
    .config/alacritty \
    .config/wofi \
    .config/dunst
```

### Restore Dotfiles

```bash
tar -xzf dotfiles-backup-20XX0101.tar.gz -C ~
```

### Backup ROS 2 Workspace

```bash
cd ~/ros2_ws
tar -czf ros2-ws-backup-$(date +%Y%m%d).tar.gz src
```

---

## Next Steps

1. **Learn Sway:** Practice keybindings
2. **Customize theme:** Try both Gruvbox and Nord
3. **Start ROS 2 project:** Create first package
4. **Train ML model:** Test PyTorch with CUDA
5. **Play games:** Install Steam games

**You're all set! Enjoy your minimal, powerful development environment! 🚀**
