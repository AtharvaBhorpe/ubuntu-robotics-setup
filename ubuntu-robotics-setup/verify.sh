#!/bin/bash
################################################################################
# Verification Script
# Check that all components are installed correctly
################################################################################

set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔═══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║           System Verification                                 ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════════════════════╝${NC}"
echo ""

check() {
    if $1 &>/dev/null; then
        echo -e "${GREEN}✓${NC} $2"
        return 0
    else
        echo -e "${RED}✗${NC} $2"
        return 1
    fi
}

# Base System
echo -e "${YELLOW}Base System:${NC}"
check "command -v git" "Git installed"
check "command -v vim" "Vim installed"
check "systemctl is-active tlp" "TLP running"

# Kernel
KERNEL_VERSION=$(uname -r | cut -d'.' -f1,2)
if (( $(echo "$KERNEL_VERSION >= 6.11" | bc -l) )); then
    echo -e "${GREEN}✓${NC} Kernel version: $(uname -r)"
else
    echo -e "${YELLOW}⚠${NC} Kernel version: $(uname -r) (recommend 6.11+)"
fi

# NVIDIA
echo ""
echo -e "${YELLOW}NVIDIA:${NC}"
check "command -v nvidia-smi" "NVIDIA drivers installed"
if command -v nvidia-smi &>/dev/null; then
    nvidia-smi --query-gpu=name,driver_version --format=csv,noheader | while read line; do
        echo -e "${GREEN}  ${NC}GPU: $line"
    done
fi

# Desktop
echo ""
echo -e "${YELLOW}Desktop Environment:${NC}"
check "command -v sway" "Sway installed"
check "command -v waybar" "Waybar installed"
check "command -v alacritty" "Alacritty installed"
check "command -v wofi" "Wofi installed"
check "command -v gnome-shell" "GNOME installed"

# ROS 2
echo ""
echo -e "${YELLOW}ROS 2:${NC}"
if [ -f /opt/ros/jazzy/setup.bash ]; then
    echo -e "${GREEN}✓${NC} ROS 2 Jazzy installed"
    check "[ -d ~/ros2_ws ]" "ROS 2 workspace created"
else
    echo -e "${RED}✗${NC} ROS 2 Jazzy not found"
fi

# AI/ML
echo ""
echo -e "${YELLOW}AI/ML:${NC}"
check "command -v nvcc" "CUDA installed"
if command -v nvcc &>/dev/null; then
    CUDA_VERSION=$(nvcc --version | grep "release" | awk '{print $6}' | cut -c2-)
    echo -e "${GREEN}  ${NC}CUDA version: $CUDA_VERSION"
fi
check "[ -d ~/ml-env/torch-env ]" "PyTorch environment"
check "[ -d ~/ml-env/tf-env ]" "TensorFlow environment"
check "command -v jupyter-lab" "Jupyter Lab installed"

# Gaming
echo ""
echo -e "${YELLOW}Gaming:${NC}"
check "command -v steam" "Steam installed"
check "command -v lutris" "Lutris installed"
check "command -v gamemoderun" "GameMode installed"
check "command -v mangohud" "MangoHud installed"

# Development
echo ""
echo -e "${YELLOW}Development Tools:${NC}"
check "command -v code" "VS Code installed"
check "command -v docker" "Docker installed"
check "docker ps" "Docker running"
check "command -v rustc" "Rust installed"
check "command -v node" "Node.js installed"
check "command -v go" "Go installed"

# Modern CLI tools
echo ""
echo -e "${YELLOW}Modern CLI Tools:${NC}"
check "command -v rg" "ripgrep (rg)"
check "command -v fd" "fd-find (fd)"
check "command -v bat" "bat"
check "command -v eza" "eza"
check "command -v fzf" "fzf"

# Dotfiles
echo ""
echo -e "${YELLOW}Dotfiles:${NC}"
check "[ -f ~/.config/sway/config ]" "Sway config"
check "[ -f ~/.config/waybar/config ]" "Waybar config"
check "[ -f ~/.config/alacritty/alacritty.toml ]" "Alacritty config"
check "[ -f ~/.config/sway/switch-theme.sh ]" "Theme switcher"

echo ""
echo -e "${GREEN}╔═══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║           Verification Complete                               ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "Next steps:"
echo "1. If using Sway for first time, log out and select 'Sway' at login"
echo "2. Read keybindings: cat ~/.config/sway/keybindings.txt"
echo "3. Switch theme: ~/.config/sway/switch-theme.sh nord"
echo ""
