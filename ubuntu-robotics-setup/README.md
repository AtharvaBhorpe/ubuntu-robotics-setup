# Ubuntu 24.04 Robotics & AI/ML Development Setup

Automated installation scripts for **Lenovo Legion 5 Gen 10** (Ryzen AI 350 + RTX 5060) optimized for robotics development, AI/ML workloads, and gaming.

**Desktop:** Sway (Wayland tiling compositor) + GNOME minimal backup  
**Terminal:** Alacritty  
**Themes:** Gruvbox (default) + Nord

---

## ✨ Features

### Core Stack
- **Sway Wayland** - Minimal, efficient tiling window manager
- **GNOME minimal** - Stable backup desktop environment
- **ROS 2 Jazzy** - Latest ROS 2 LTS with MoveIt, Gazebo, micro-ROS
- **CUDA 12.6** - Full NVIDIA stack with cuDNN, TensorRT
- **AI/ML** - PyTorch, TensorFlow, OpenCV (CUDA-accelerated)
- **Gaming** - Steam, Lutris, GameMode, MangoHud, Proton GE

### Hardware Optimizations
- Mainline kernel 6.11+ (Ryzen AI 350 + RTX 5060 support)
- NVIDIA driver 570+ (RTX 50-series)
- OpenCV compiled for compute capability 8.9
- TLP power management for battery life
- Wayland with NVIDIA-specific configurations

### Developer Experience
- **Modern terminal**: Alacritty with Gruvbox/Nord themes
- **Modern CLI tools**: ripgrep, fd, bat, eza, fzf, lazygit, zoxide
- **VS Code** with robotics/AI extensions
- **Docker** with NVIDIA Container Toolkit
- **Two beautiful themes**: Switch instantly between Gruvbox and Nord

---

## 🚀 Quick Start

### 1. Fresh Ubuntu Server 24.04 Install

Download [Ubuntu 24.04 Server](https://ubuntu.com/download/server) and install on your Legion 5.

**During installation:**
- No need to install any additional packages
- Skip Docker, SSH server, etc. - the scripts handle everything

### 2. Clone Repository

```bash
sudo apt update && sudo apt install -y git
git clone https://github.com/YOUR_USERNAME/ubuntu-robotics-setup.git
cd ubuntu-robotics-setup
chmod +x *.sh scripts/*.sh
```

### 3. Run Installation

```bash
./install.sh
```

**Select modules:**
- `a` - Install ALL (recommended for first-time setup)
- `c` - Choose specific modules

**Installation time:** ~1.5-2 hours (mostly unattended)

### 4. Reboot

```bash
sudo reboot
```

### 5. Select Sway at Login

At the login screen:
1. Enter your username
2. Look for session selector (gear icon ⚙️)
3. Select **"Sway"**
4. Log in

---

## 📦 Modules

| Module | Time | Description |
|--------|------|-------------|
| **01-base-system** | ~15 min | Kernel 6.11+, NVIDIA 570+, essentials, power management |
| **02-desktop** | ~10 min | Sway, GNOME minimal, Waybar, Alacritty, Wofi |
| **03-robotics** | ~15 min | ROS 2 Jazzy, MoveIt, Gazebo, micro-ROS, Isaac Sim deps |
| **04-ai-ml** | ~45 min | CUDA 12.6, PyTorch, TensorFlow, OpenCV (CUDA build) |
| **05-gaming** | ~10 min | Steam, Lutris, GameMode, MangoHud, Wine, Discord |
| **06-development** | ~15 min | VS Code, Docker (NVIDIA), Rust, Node.js, Go, CLI tools |
| **07-dotfiles** | ~1 min | Sway, Waybar, Alacritty configs (Gruvbox + Nord) |

**Total:** ~1.5-2 hours

---

## ⌨️ Sway Keybindings

### Essential

| Key | Action |
|-----|--------|
| `Super + Return` | Terminal (Alacritty) |
| `Super + D` | App launcher (Wofi) |
| `Super + Q` | Close window |
| `Super + Shift + E` | Exit Sway |

### Window Management

| Key | Action |
|-----|--------|
| `Super + H/J/K/L` | Focus window (Vim keys) |
| `Super + Shift + H/J/K/L` | Move window |
| `Super + 1-9` | Switch workspace |
| `Super + Shift + 1-9` | Move to workspace |
| `Super + F` | Fullscreen |
| `Super + R` | Resize mode |

### Layouts

| Key | Action |
|-----|--------|
| `Super + B` | Horizontal split |
| `Super + V` | Vertical split |
| `Super + S` | Stacking layout |
| `Super + W` | Tabbed layout |
| `Super + E` | Toggle split |

### System

| Key | Action |
|-----|--------|
| `Print` | Screenshot area |
| `Shift + Print` | Screenshot to file |
| `Super + L` | Lock screen |
| `XF86AudioMute` | Toggle mute |
| `XF86MonBrightnessUp/Down` | Brightness |

**Full list:** `cat ~/.config/sway/keybindings.txt`

---

## 🎨 Themes

### Switch Themes

```bash
# Switch to Gruvbox (warm, vintage)
~/.config/sway/switch-theme.sh gruvbox

# Switch to Nord (cool, modern)
~/.config/sway/switch-theme.sh nord
```

Instantly updates:
- Sway colors
- Waybar
- Alacritty
- Wofi
- Dunst notifications

### Gruvbox (Default)

Warm, retro-inspired color scheme.
- Background: `#1d2021` (dark brown)
- Accent: `#458588` (blue)
- Perfect for: Long coding sessions, low-light

### Nord

Cool, modern Arctic-inspired color scheme.
- Background: `#2e3440` (dark blue-grey)
- Accent: `#5e81ac` (frost blue)
- Perfect for: Clean aesthetics, high contrast

---

## 🤖 ROS 2 Usage

### Activate ROS 2

```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash

# Or use alias
cs  # source ROS 2 workspace
```

### Common Commands

```bash
cw   # cd ~/ros2_ws
cb   # colcon build --symlink-install
cs   # source workspace
```

### Workspace Structure

```
~/ros2_ws/
├── src/        # Your ROS 2 packages
├── build/      # Build files
├── install/    # Installed packages
└── log/        # Build logs
```

---

## 🧠 AI/ML Usage

### Virtual Environments

```bash
# PyTorch (CUDA 12.1)
torch-env

# TensorFlow
tf-env

# Deactivate
deactivate
```

### Test CUDA

```bash
# PyTorch
torch-env
python -c "import torch; print(torch.cuda.is_available())"

# TensorFlow
tf-env
python -c "import tensorflow as tf; print(tf.config.list_physical_devices('GPU'))"
```

### Jupyter Lab

```bash
jupyter-lab
# Opens on http://localhost:8888
```

### OpenCV with CUDA

Built from source with:
- CUDA support
- cuDNN integration
- Compute capability 8.9 (RTX 5060)

```python
import cv2
print(cv2.getBuildInformation())  # Check CUDA support
```

---

## 🎮 Gaming

### Enable Performance Mode

```bash
game-on   # CPU to performance mode
game-off  # CPU to powersave mode
```

### Launch Games with Optimization

```bash
gamemoderun mangohud %command%
```

Add to Steam launch options:
```
gamemoderun mangohud %command%
```

### Install Proton GE

```bash
protonup-qt
```

---

## 🔧 Maintenance

### Interactive Helper

```bash
./helper.sh
```

Menu includes:
- Update packages
- Update NVIDIA drivers
- Build ROS 2 workspace
- Switch themes
- Test Docker NVIDIA
- Gaming mode toggle
- System info

### Manual Commands

```bash
# Update everything
sudo apt update && sudo apt upgrade -y

# Verify installation
./verify.sh

# Check NVIDIA
nvidia-smi

# Check CUDA
nvcc --version

# Check ROS 2
ros2 --version
```

---

## 📁 Directory Structure

```
ubuntu-robotics-setup/
├── install.sh              # Main installation script
├── verify.sh               # Verification script
├── helper.sh               # Interactive helper menu
├── scripts/
│   ├── 01-base-system.sh   # Kernel, NVIDIA, essentials
│   ├── 02-desktop.sh       # Sway + GNOME minimal
│   ├── 03-robotics.sh      # ROS 2 Jazzy
│   ├── 04-ai-ml.sh         # CUDA, PyTorch, TensorFlow
│   ├── 05-gaming.sh        # Steam, Lutris, etc.
│   ├── 06-development.sh   # VS Code, Docker, tools
│   └── 07-dotfiles.sh      # Sway/Waybar/Alacritty configs
├── docs/
│   ├── SETUP_GUIDE.md      # Detailed setup guide
│   └── QUICK_REFERENCE.md  # Command cheat sheet
└── README.md               # This file
```

---

## 🖥️ System Requirements

### Hardware (Optimized For)
- **CPU:** AMD Ryzen AI 350
- **GPU:** NVIDIA RTX 5060
- **RAM:** 16GB+ recommended
- **Storage:** 100GB+ free space

### OS
- **Ubuntu 24.04 LTS Server** (Noble Numbat)
- Fresh install recommended
- No desktop environment pre-installed

---

## 📊 Performance

### RAM Usage (Idle)

| Desktop | RAM |
|---------|-----|
| Sway | ~800 MB |
| GNOME | ~1.2 GB |

### Boot Time

- Ubuntu Server base: ~15s
- Sway session: ~18s
- GNOME session: ~25s

---

## 🆘 Troubleshooting

### Sway won't start

```bash
# Check Wayland session
echo $XDG_SESSION_TYPE

# View Sway logs
journalctl -u sway

# Try GNOME backup
# Select "Ubuntu" at login
```

### NVIDIA issues

```bash
# Check driver
nvidia-smi

# Reinstall driver
sudo apt install --reinstall nvidia-driver-570

# Check Wayland variables
env | grep -E 'WLR|GBM|LIBVA'
```

### ROS 2 not found

```bash
# Source ROS 2
source /opt/ros/jazzy/setup.bash

# Add to .bashrc
echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc
```

### Theme not applying

```bash
# Re-run theme switcher
~/.config/sway/switch-theme.sh gruvbox

# Reload Sway
swaymsg reload
```

---

## 🔄 Switching Desktop Environments

At login screen, select:
- **Sway** - Primary (lightweight, tiling)
- **Ubuntu** - GNOME Wayland (backup)

Both use Wayland, both work with NVIDIA.

---

## 🎯 Use Cases

### Robotics Development
- ROS 2 Jazzy with MoveIt for manipulation
- Gazebo for simulation
- Isaac Sim ready (dependencies installed)
- micro-ROS for ESP32 integration

### AI/ML Research
- PyTorch for deep learning
- TensorFlow for production models
- OpenCV with CUDA for computer vision
- Jupyter Lab for experimentation

### Gaming
- Steam with Proton
- Native Linux games
- MangoHud for FPS monitoring
- GameMode for performance boost

### Daily Driver
- Sway for productivity (tiling workflow)
- GNOME for familiar experience
- Modern CLI tools
- Development-ready out of the box

---

## 🤝 Contributing

Improvements welcome! Areas of interest:
- Additional themes (Catppuccin, Tokyo Night, etc.)
- More ROS 2 packages
- Isaac Sim full installation
- Additional desktop environments

---

## 📝 License

MIT License - Feel free to use and modify

---

## 🙏 Acknowledgments

- **Sway** - i3-compatible Wayland compositor
- **ROS 2** - Robot Operating System
- **NVIDIA** - CUDA toolkit and drivers
- **Gruvbox** - Retro groove color scheme
- **Nord** - Arctic-inspired color palette

---

## 📞 Support

- **Documentation:** See `docs/` folder
- **Keybindings:** `~/.config/sway/keybindings.txt`
- **Helper menu:** `./helper.sh`
- **Verification:** `./verify.sh`

**Enjoy your minimal, modern robotics development environment! 🚀**
