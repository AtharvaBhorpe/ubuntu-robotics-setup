#!/bin/bash
################################################################################
# Ubuntu 24.04 Robotics Setup - Main Installation Script
# Optimized for: Lenovo Legion 5 Gen 10 (Ryzen AI 350 + RTX 5060)
# Desktop: Sway (Wayland) + GNOME minimal backup
################################################################################

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$HOME/setup-$(date +%Y%m%d-%H%M%S).log"

# Log function
log() {
    echo -e "${GREEN}[$(date +'%Y-%m-%d %H:%M:%S')]${NC} $1" | tee -a "$LOG_FILE"
}

error() {
    echo -e "${RED}[ERROR]${NC} $1" | tee -a "$LOG_FILE"
}

# Header
clear
echo -e "${BLUE}╔═══════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║                                                                   ║${NC}"
echo -e "${BLUE}║        Ubuntu 24.04 Robotics & AI/ML Development Setup           ║${NC}"
echo -e "${BLUE}║                                                                   ║${NC}"
echo -e "${BLUE}║  Desktop: Sway (Wayland) + GNOME minimal backup                   ║${NC}"
echo -e "${BLUE}║  Target: Lenovo Legion 5 Gen 10 (Ryzen AI 350 + RTX 5060)        ║${NC}"
echo -e "${BLUE}║                                                                   ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════════════════════════╝${NC}"
echo ""

log "Installation started. Log file: $LOG_FILE"

# Check if running on Ubuntu 24.04
if [ ! -f /etc/lsb-release ]; then
    error "Not running on Ubuntu!"
    exit 1
fi

source /etc/lsb-release
if [ "$DISTRIB_RELEASE" != "24.04" ]; then
    error "This script requires Ubuntu 24.04 LTS"
    exit 1
fi

log "Ubuntu 24.04 LTS detected ✓"

# Module selection
echo ""
echo -e "${YELLOW}Installation Modules:${NC}"
echo ""
echo "  1. Base System        (~15 min) - Kernel 6.11+, NVIDIA drivers, essentials"
echo "  2. Desktop (Sway)     (~10 min) - Sway compositor + GNOME minimal backup"
echo "  3. Robotics (ROS 2)   (~15 min) - ROS 2 Jazzy, MoveIt, Gazebo, micro-ROS"
echo "  4. AI/ML              (~45 min) - CUDA, PyTorch, TensorFlow, OpenCV (CUDA)"
echo "  5. Gaming             (~10 min) - Steam, Lutris, GameMode, MangoHud"
echo "  6. Development        (~15 min) - VS Code, Docker (NVIDIA), CLI tools"
echo "  7. Dotfiles           (~1 min)  - Sway, Waybar, Alacritty configs (Gruvbox/Nord)"
echo ""
echo -e "${YELLOW}Options:${NC}"
echo "  a) Install all modules"
echo "  c) Choose specific modules"
echo "  q) Quit"
echo ""
read -p "Enter choice [a]: " choice
choice=${choice:-a}

# Module flags
declare -A modules
modules=(
    [base]=false
    [desktop]=false
    [robotics]=false
    [aiml]=false
    [gaming]=false
    [dev]=false
    [dotfiles]=false
)

case $choice in
    a|A)
        log "Installing ALL modules"
        for key in "${!modules[@]}"; do
            modules[$key]=true
        done
        ;;
    c|C)
        echo ""
        for mod in base desktop robotics aiml gaming dev dotfiles; do
            read -p "Install ${mod}? (y/N) " -n 1 -r
            echo
            if [[ $REPLY =~ ^[Yy]$ ]]; then
                modules[$mod]=true
            fi
        done
        ;;
    q|Q)
        log "Installation cancelled"
        exit 0
        ;;
    *)
        error "Invalid choice"
        exit 1
        ;;
esac

# Confirm
echo ""
echo -e "${YELLOW}Modules to install:${NC}"
for mod in "${!modules[@]}"; do
    if [ "${modules[$mod]}" = true ]; then
        echo "  ✓ $mod"
    fi
done
echo ""
read -p "Continue with installation? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    log "Installation cancelled"
    exit 0
fi

# Execute modules
cd "$SCRIPT_DIR/scripts"

execute_module() {
    local module=$1
    local script=$2
    
    if [ "${modules[$module]}" = true ]; then
        log "=== Installing: $module ==="
        if bash "$script" 2>&1 | tee -a "$LOG_FILE"; then
            log "✓ $module completed successfully"
        else
            error "$module failed!"
            read -p "Continue anyway? (y/N) " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                exit 1
            fi
        fi
    fi
}

execute_module "base" "01-base-system.sh"
execute_module "desktop" "02-desktop.sh"
execute_module "robotics" "03-robotics.sh"
execute_module "aiml" "04-ai-ml.sh"
execute_module "gaming" "05-gaming.sh"
execute_module "dev" "06-development.sh"
execute_module "dotfiles" "07-dotfiles.sh"

# Final message
echo ""
echo -e "${GREEN}╔═══════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║                                                                   ║${NC}"
echo -e "${GREEN}║                    Installation Complete! 🎉                      ║${NC}"
echo -e "${GREEN}║                                                                   ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════════════════════════╝${NC}"
echo ""
log "Installation completed successfully!"
echo -e "${YELLOW}Next steps:${NC}"
echo ""
echo "1. Reboot your system:"
echo "   ${BLUE}sudo reboot${NC}"
echo ""
echo "2. After reboot, run verification:"
echo "   ${BLUE}./verify.sh${NC}"
echo ""
echo "3. Choose desktop environment at login:"
echo "   - Sway (primary)"
echo "   - Ubuntu (GNOME minimal backup)"
echo ""
echo "4. Sway keybindings:"
echo "   - Super+Return: Terminal (Alacritty)"
echo "   - Super+D: Launcher (Wofi)"
echo "   - Super+Q: Close window"
echo "   - Super+Shift+E: Exit Sway"
echo ""
echo "5. Switch theme:"
echo "   ${BLUE}~/.config/sway/switch-theme.sh gruvbox${NC}  # or nord"
echo ""
echo -e "${YELLOW}Log file:${NC} $LOG_FILE"
echo ""

read -p "Reboot now? (y/N) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    sudo reboot
fi
