#!/bin/bash
################################################################################
# Helper Script
# Interactive menu for common maintenance tasks
################################################################################

set -e

BLUE='\033[0;34m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

show_menu() {
    clear
    echo -e "${BLUE}╔═══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BLUE}║              Ubuntu Robotics Setup - Helper                   ║${NC}"
    echo -e "${BLUE}╚═══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${YELLOW}System Maintenance:${NC}"
    echo "  1) Update all packages"
    echo "  2) Update NVIDIA drivers"
    echo "  3) Check system status"
    echo ""
    echo -e "${YELLOW}ROS 2:${NC}"
    echo "  4) Build ROS 2 workspace"
    echo "  5) Clean ROS 2 workspace"
    echo "  6) Source ROS 2 environment"
    echo ""
    echo -e "${YELLOW}AI/ML:${NC}"
    echo "  7) Activate PyTorch environment"
    echo "  8) Activate TensorFlow environment"
    echo "  9) Update ML packages"
    echo ""
    echo -e "${YELLOW}Desktop/Themes:${NC}"
    echo "  10) Switch to Gruvbox theme"
    echo "  11) Switch to Nord theme"
    echo "  12) Show Sway keybindings"
    echo ""
    echo -e "${YELLOW}Docker:${NC}"
    echo "  13) Test NVIDIA Docker"
    echo "  14) Clean Docker system"
    echo ""
    echo -e "${YELLOW}Other:${NC}"
    echo "  15) Gaming mode ON"
    echo "  16) Gaming mode OFF"
    echo "  17) Show system info"
    echo ""
    echo "  0) Exit"
    echo ""
    read -p "Enter choice: " choice
}

while true; do
    show_menu
    
    case $choice in
        1)
            echo -e "${GREEN}Updating all packages...${NC}"
            sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y
            read -p "Press Enter to continue..."
            ;;
        2)
            echo -e "${GREEN}Updating NVIDIA drivers...${NC}"
            sudo add-apt-repository -y ppa:graphics-drivers/ppa
            sudo apt update
            sudo ubuntu-drivers autoinstall
            read -p "Press Enter to continue..."
            ;;
        3)
            echo -e "${GREEN}System status:${NC}"
            ./verify.sh
            read -p "Press Enter to continue..."
            ;;
        4)
            echo -e "${GREEN}Building ROS 2 workspace...${NC}"
            cd ~/ros2_ws
            colcon build --symlink-install
            source install/setup.bash
            read -p "Press Enter to continue..."
            ;;
        5)
            echo -e "${GREEN}Cleaning ROS 2 workspace...${NC}"
            cd ~/ros2_ws
            rm -rf build install log
            read -p "Press Enter to continue..."
            ;;
        6)
            echo -e "${GREEN}Sourcing ROS 2 environment...${NC}"
            source /opt/ros/jazzy/setup.bash
            source ~/ros2_ws/install/setup.bash
            echo "ROS 2 environment sourced. Open new terminal or run:"
            echo "source /opt/ros/jazzy/setup.bash && source ~/ros2_ws/install/setup.bash"
            read -p "Press Enter to continue..."
            ;;
        7)
            echo -e "${GREEN}Activating PyTorch environment...${NC}"
            echo "Run: source ~/ml-env/torch-env/bin/activate"
            read -p "Press Enter to continue..."
            ;;
        8)
            echo -e "${GREEN}Activating TensorFlow environment...${NC}"
            echo "Run: source ~/ml-env/tf-env/bin/activate"
            read -p "Press Enter to continue..."
            ;;
        9)
            echo -e "${GREEN}Updating ML packages...${NC}"
            source ~/ml-env/torch-env/bin/activate
            pip install --upgrade torch torchvision torchaudio transformers
            deactivate
            source ~/ml-env/tf-env/bin/activate
            pip install --upgrade tensorflow
            deactivate
            read -p "Press Enter to continue..."
            ;;
        10)
            echo -e "${GREEN}Switching to Gruvbox theme...${NC}"
            ~/.config/sway/switch-theme.sh gruvbox
            read -p "Press Enter to continue..."
            ;;
        11)
            echo -e "${GREEN}Switching to Nord theme...${NC}"
            ~/.config/sway/switch-theme.sh nord
            read -p "Press Enter to continue..."
            ;;
        12)
            cat ~/.config/sway/keybindings.txt
            read -p "Press Enter to continue..."
            ;;
        13)
            echo -e "${GREEN}Testing NVIDIA Docker...${NC}"
            docker run --rm --gpus all nvidia/cuda:12.6.0-base-ubuntu24.04 nvidia-smi
            read -p "Press Enter to continue..."
            ;;
        14)
            echo -e "${GREEN}Cleaning Docker system...${NC}"
            docker system prune -af
            read -p "Press Enter to continue..."
            ;;
        15)
            echo -e "${GREEN}Enabling gaming mode...${NC}"
            echo performance | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor
            echo "Gaming mode ON - CPU set to performance"
            read -p "Press Enter to continue..."
            ;;
        16)
            echo -e "${GREEN}Disabling gaming mode...${NC}"
            echo powersave | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor
            echo "Gaming mode OFF - CPU set to powersave"
            read -p "Press Enter to continue..."
            ;;
        17)
            echo -e "${GREEN}System information:${NC}"
            echo ""
            echo "Kernel: $(uname -r)"
            echo "GPU: $(nvidia-smi --query-gpu=name --format=csv,noheader)"
            echo "Driver: $(nvidia-smi --query-gpu=driver_version --format=csv,noheader)"
            echo "CUDA: $(nvcc --version | grep "release" | awk '{print $6}' | cut -c2-)"
            echo "ROS 2: Jazzy $([ -f /opt/ros/jazzy/setup.bash ] && echo '✓' || echo '✗')"
            echo "Desktop: $XDG_SESSION_DESKTOP"
            echo "Theme: $(readlink ~/.config/sway/theme | grep -o 'gruvbox\|nord')"
            echo ""
            read -p "Press Enter to continue..."
            ;;
        0)
            echo "Goodbye!"
            exit 0
            ;;
        *)
            echo "Invalid choice"
            read -p "Press Enter to continue..."
            ;;
    esac
done
