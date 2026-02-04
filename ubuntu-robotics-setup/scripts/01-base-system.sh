#!/bin/bash
################################################################################
# Module 01: Base System Setup
# - Mainline kernel 6.11+ (for Ryzen AI 350 + RTX 5060)
# - NVIDIA drivers 560+
# - Essential system packages
# - Power management
################################################################################

set -e

echo "Installing base system components..."

# Enable required repositories
echo "Enabling required repositories..."
sudo add-apt-repository -y universe
sudo add-apt-repository -y multiverse
sudo apt update

# Install mainline kernel (6.11+ for new hardware support)
echo "Installing mainline kernel 6.11+..."
sudo add-apt-repository -y ppa:cappelikan/ppa
sudo apt update
sudo apt install -y mainline

# AMD microcode and firmware
echo "Installing AMD microcode..."
sudo apt install -y \
    amd64-microcode \
    firmware-linux \
    firmware-linux-nonfree

# Add NVIDIA graphics drivers PPA
echo "Adding NVIDIA graphics drivers PPA..."
sudo add-apt-repository -y ppa:graphics-drivers/ppa
sudo apt update

# Install NVIDIA driver 560+ (RTX 5060 support)
echo "Installing NVIDIA driver 570..."
sudo apt install -y \
    nvidia-driver-570 \
    nvidia-settings \
    nvidia-utils-570

# Install essential system packages
echo "Installing essential packages..."
sudo apt install -y \
    build-essential \
    cmake \
    git \
    git-lfs \
    curl \
    wget \
    vim \
    neovim \
    htop \
    btop \
    tree \
    unzip \
    p7zip-full \
    software-properties-common \
    apt-transport-https \
    ca-certificates \
    gnupg \
    lsb-release

# Power management for laptop
echo "Installing power management tools..."
sudo apt install -y \
    tlp \
    tlp-rdw \
    powertop \
    laptop-mode-tools

# Enable and configure TLP
sudo systemctl enable tlp
sudo systemctl start tlp

# Network tools
echo "Installing network tools..."
sudo apt install -y \
    network-manager \
    network-manager-gnome \
    wireless-tools \
    net-tools \
    iw

# System utilities
echo "Installing system utilities..."
sudo apt install -y \
    dkms \
    linux-headers-generic \
    bash-completion \
    command-not-found \
    rsync \
    ssh \
    ufw \
    thermald

# Enable firewall
sudo ufw enable

# Performance tools
sudo apt install -y \
    cpufrequtils \
    stress \
    s-tui

# Create directories
mkdir -p ~/Downloads
mkdir -p ~/Documents
mkdir -p ~/Pictures/screenshots
mkdir -p ~/Projects
mkdir -p ~/.local/bin

echo "✓ Base system setup complete"
echo ""
echo "Note: Kernel 6.11+ will be available after reboot"
echo "Use 'mainline' GUI to install latest kernel if needed"
