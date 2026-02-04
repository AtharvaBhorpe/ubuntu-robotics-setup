# Quick Reference Guide

Essential commands and shortcuts for your Ubuntu Robotics setup.

---

## Sway Keybindings

### Core
- `Super + Return` - Terminal
- `Super + D` - App launcher
- `Super + Q` - Close window
- `Super + Shift + C` - Reload Sway
- `Super + Shift + E` - Exit Sway

### Navigation
- `Super + H/J/K/L` - Focus window (Vim)
- `Super + Arrows` - Focus window (Arrows)
- `Super + 1-9` - Switch workspace
- `Super + Shift + 1-9` - Move to workspace

### Layout
- `Super + B` - Horizontal split
- `Super + V` - Vertical split
- `Super + S` - Stacking
- `Super + W` - Tabbed
- `Super + E` - Toggle split
- `Super + F` - Fullscreen
- `Super + Shift + Space` - Float/Tile

### Screenshots
- `Print` - Area screenshot (clipboard)
- `Shift + Print` - Area screenshot (file)
- `Super + Print` - Full screenshot

### System
- `Super + L` - Lock screen
- `XF86AudioMute` - Mute
- `XF86MonBrightnessUp/Down` - Brightness

---

## Theme Switching

```bash
# Gruvbox (warm, vintage)
~/.config/sway/switch-theme.sh gruvbox

# Nord (cool, modern)
~/.config/sway/switch-theme.sh nord
```

---

## ROS 2 Commands

### Sourcing
```bash
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash

# Or use aliases
cs  # Source workspace
```

### Workspace
```bash
cw  # cd ~/ros2_ws
cb  # colcon build --symlink-install
```

### Common ROS 2
```bash
ros2 run <package> <node>
ros2 launch <package> <launch_file>
ros2 topic list
ros2 topic echo /topic_name
ros2 node list
ros2 pkg create <pkg_name> --build-type ament_python
```

---

## AI/ML Commands

### Virtual Environments
```bash
torch-env       # Activate PyTorch
tf-env          # Activate TensorFlow
deactivate      # Deactivate current env
```

### Test CUDA
```bash
# PyTorch
torch-env
python -c "import torch; print(torch.cuda.is_available())"

# TensorFlow
tf-env
python -c "import tensorflow as tf; print(tf.config.list_physical_devices('GPU'))"

# CUDA directly
nvcc --version
nvidia-smi
```

### Jupyter
```bash
jupyter-lab  # Opens on http://localhost:8888
```

---

## Docker Commands

### Basic
```bash
docker ps               # Running containers
docker images           # List images
docker system prune -a  # Clean everything
```

### NVIDIA
```bash
# Test NVIDIA Docker
docker run --rm --gpus all nvidia/cuda:12.6.0-base-ubuntu24.04 nvidia-smi

# Run with GPU
docker run --gpus all <image>
```

### Docker Compose
```bash
docker compose up -d    # Start services
docker compose down     # Stop services
docker compose logs     # View logs
```

---

## Git Commands

```bash
git status
git add .
git commit -m "message"
git push
git pull
git log --oneline
lazygit  # Interactive Git TUI
```

---

## Modern CLI Tools

### File Navigation
```bash
ll          # eza -la (better ls)
cd project  # z project (smart cd)
tree        # Directory tree
```

### File Search
```bash
fd pattern              # Better find
rg "search text"        # Better grep
fzf                     # Fuzzy finder
```

### File Viewing
```bash
bat file.txt           # Better cat (syntax highlighting)
bat -p file.txt        # Plain output
```

---

## System Management

### Updates
```bash
sudo apt update && sudo apt upgrade -y
sudo apt autoremove -y
```

### Services
```bash
sudo systemctl status <service>
sudo systemctl start <service>
sudo systemctl stop <service>
sudo systemctl restart <service>
```

### Processes
```bash
htop        # Interactive process viewer
btop        # Modern resource monitor
ps aux      # List all processes
kill <PID>  # Kill process
```

---

## Gaming

### Performance Mode
```bash
game-on     # Enable performance mode
game-off    # Disable performance mode
```

### Launch Games
```bash
# Steam launch options:
gamemoderun mangohud %command%
```

### Proton GE
```bash
protonup-qt  # GUI to install/manage Proton GE
```

---

## Maintenance Scripts

```bash
./verify.sh     # Verify installation
./helper.sh     # Interactive menu
```

---

## Configuration Files

### Sway
```bash
~/.config/sway/config              # Main config
~/.config/sway/theme               # Current theme (symlink)
~/.config/sway/theme-gruvbox       # Gruvbox colors
~/.config/sway/theme-nord          # Nord colors
~/.config/sway/switch-theme.sh     # Theme switcher
~/.config/sway/keybindings.txt     # Keybinding cheat sheet
```

### Waybar
```bash
~/.config/waybar/config            # Current config (symlink)
~/.config/waybar/style.css         # Current style (symlink)
~/.config/waybar/config-gruvbox    # Gruvbox config
~/.config/waybar/config-nord       # Nord config
```

### Alacritty
```bash
~/.config/alacritty/alacritty.toml           # Current config (symlink)
~/.config/alacritty/alacritty-gruvbox.toml   # Gruvbox config
~/.config/alacritty/alacritty-nord.toml      # Nord config
```

### Edit Configs
```bash
# Sway
vim ~/.config/sway/config
swaymsg reload

# Waybar
vim ~/.config/waybar/config
killall waybar && waybar &

# Alacritty
vim ~/.config/alacritty/alacritty.toml
# Automatically reloads
```

---

## Package Management

### APT
```bash
sudo apt search <package>
sudo apt install <package>
sudo apt remove <package>
sudo apt purge <package>
sudo apt autoremove
```

### pip (Python)
```bash
pip install <package>
pip install --upgrade <package>
pip list
pip freeze > requirements.txt
```

### npm (Node.js)
```bash
npm install <package>
npm install -g <package>
npm update
npm list -g --depth=0
```

---

## Networking

### WiFi
```bash
nmcli device wifi list
nmcli device wifi connect "SSID" password "PASSWORD"
nmcli device status
```

### Check Connectivity
```bash
ping google.com
ip a
ip route
```

---

## File Management

### Thunar (GUI)
```bash
thunar          # Open file manager
thunar ~/path   # Open specific path
```

### CLI
```bash
cp source dest          # Copy
mv source dest          # Move/rename
rm file                 # Remove file
rm -r directory         # Remove directory
mkdir directory         # Create directory
ln -s target link       # Symbolic link
```

---

## Tmux

### Sessions
```bash
tmux                    # New session
tmux new -s name        # Named session
tmux ls                 # List sessions
tmux attach -t name     # Attach to session
tmux kill-session -t name
```

### Inside Tmux
- `Ctrl+Space` - Prefix key
- `Ctrl+Space |` - Split vertical
- `Ctrl+Space -` - Split horizontal
- `Ctrl+Space Arrow` - Navigate panes
- `Ctrl+Space D` - Detach session

---

## Quick Diagnostics

```bash
# System info
uname -a               # Kernel version
lsb_release -a         # Ubuntu version
nvidia-smi             # GPU info
free -h                # RAM usage
df -h                  # Disk usage

# ROS 2
ros2 doctor            # Check ROS 2 health

# Python envs
which python           # Current Python
pip list               # Installed packages

# Network
ip a                   # IP addresses
ping -c 4 google.com   # Test connectivity
```

---

## Logs

```bash
# System logs
journalctl -xe                  # Recent errors
journalctl -u sway              # Sway logs
journalctl -f                   # Follow logs

# Installation log
cat ~/setup-*.log               # Setup script log
```

---

## Useful Paths

```
~/ros2_ws/              # ROS 2 workspace
~/ml-env/               # Python virtual environments
~/.config/              # User configs
~/Pictures/screenshots/ # Screenshots
~/Projects/             # Your projects
~/.local/bin/           # User binaries
```

---

## Emergency

### Switch to GNOME
At login, select "Ubuntu" instead of "Sway"

### TTY Access
- `Ctrl+Alt+F2` - Switch to TTY2
- `Ctrl+Alt+F1` - Back to GUI

### Kill Sway
```bash
swaymsg exit
```

### Reset Config
```bash
cd ~/ubuntu-robotics-setup
bash scripts/07-dotfiles.sh
```

---

## Performance Monitoring

```bash
# CPU/GPU
htop                # CPU usage
btop                # Modern monitor
nvidia-smi          # GPU usage
watch -n 1 nvidia-smi  # GPU real-time

# Temperature
sensors             # All temps
nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader
```

---

**Keep this reference handy! 📌**

Save as PDF: `cat QUICK_REFERENCE.md | pandoc -o quick-ref.pdf`
