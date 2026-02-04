#!/bin/bash
################################################################################
# Module 02: Desktop Environment
# - Sway (Wayland tiling compositor)
# - GNOME minimal (backup)
# - Alacritty terminal
# - Waybar, Wofi, and utilities
################################################################################

set -e

echo "Installing desktop environment..."

# Install Wayland base
echo "Installing Wayland base..."
sudo apt install -y \
    wayland-protocols \
    libwayland-client0 \
    libwayland-server0 \
    xwayland

# Install Pipewire audio
echo "Installing Pipewire audio stack..."
sudo apt install -y \
    pipewire \
    pipewire-pulse \
    wireplumber \
    pipewire-alsa \
    pipewire-audio-client-libraries \
    pavucontrol \
    pamixer \
    playerctl

# Install Sway and related tools
echo "Installing Sway..."
sudo apt install -y \
    sway \
    swayidle \
    swaylock \
    swaybg \
    swayimg \
    xdg-desktop-portal-wlr \
    xdg-desktop-portal-gtk

# Install Waybar
echo "Installing Waybar..."
sudo apt install -y waybar

# Install Wofi launcher
echo "Installing Wofi..."
sudo apt install -y wofi

# Install notification daemon
echo "Installing Dunst..."
sudo apt install -y dunst

# Install Wayland utilities
echo "Installing Wayland utilities..."
sudo apt install -y \
    grim \
    slurp \
    wl-clipboard \
    brightnessctl \
    wlsunset \
    kanshi \
    wdisplays

# Install Alacritty terminal
echo "Installing Alacritty terminal..."
sudo apt install -y alacritty

# Install fonts
echo "Installing fonts..."
sudo apt install -y \
    fonts-noto \
    fonts-noto-color-emoji \
    fonts-firacode \
    fonts-font-awesome \
    fonts-roboto \
    fonts-liberation \
    fonts-dejavu \
    fonts-cascadia-code

# Install GNOME minimal (backup DE)
echo "Installing GNOME minimal backup..."
sudo apt install -y \
    gnome-shell \
    gnome-session \
    gnome-terminal \
    nautilus \
    gnome-control-center \
    gnome-tweaks \
    gnome-system-monitor

# Install file manager and utilities
echo "Installing file manager and utilities..."
sudo apt install -y \
    thunar \
    thunar-archive-plugin \
    thunar-volman \
    file-roller \
    gvfs \
    gvfs-backends \
    gvfs-fuse \
    tumbler \
    ffmpegthumbnailer

# Image viewer
sudo apt install -y imv

# PDF viewer
sudo apt install -y \
    zathura \
    zathura-pdf-poppler

# Polkit authentication
sudo apt install -y \
    polkit-gnome \
    gnome-keyring \
    libsecret-1-0

# Bluetooth
sudo apt install -y \
    bluez \
    bluez-tools \
    blueman

# Install Brave browser
echo "Installing Brave browser..."
sudo curl -fsSLo /usr/share/keyrings/brave-browser-archive-keyring.gpg \
    https://brave-browser-apt-release.s3.brave.com/brave-browser-archive-keyring.gpg

echo "deb [signed-by=/usr/share/keyrings/brave-browser-archive-keyring.gpg] https://brave-browser-apt-release.s3.brave.com/ stable main" | \
    sudo tee /etc/apt/sources.list.d/brave-browser-release.list

sudo apt update
sudo apt install -y brave-browser

# Install Firefox
sudo apt install -y firefox

# Screenshot tools
sudo apt install -y \
    wf-recorder \
    swappy

# Autotiling for Sway
pip3 install --user --break-system-packages autotiling

# Qt Wayland support
sudo apt install -y \
    qt6-wayland \
    qt5-wayland

# Set environment variables for Wayland
cat << 'EOF' >> $HOME/.profile
# Wayland environment variables
export XDG_SESSION_TYPE=wayland
export XDG_CURRENT_DESKTOP=sway
export XDG_SESSION_DESKTOP=sway

# NVIDIA specific
export WLR_NO_HARDWARE_CURSORS=1
export LIBVA_DRIVER_NAME=nvidia
export GBM_BACKEND=nvidia-drm
export __GLX_VENDOR_LIBRARY_NAME=nvidia

# Qt applications
export QT_QPA_PLATFORM=wayland
export QT_WAYLAND_DISABLE_WINDOWDECORATION=1

# Firefox Wayland
export MOZ_ENABLE_WAYLAND=1

# Use Alacritty as default terminal
export TERMINAL=alacritty
EOF

# Create Sway config directory
mkdir -p $HOME/.config/sway
mkdir -p $HOME/.config/waybar
mkdir -p $HOME/.config/wofi
mkdir -p $HOME/.config/alacritty
mkdir -p $HOME/.config/dunst

echo "✓ Desktop environment setup complete"
echo ""
echo "Sway will be available after reboot"
echo "GNOME minimal is available as backup"
echo ""
echo "At login screen, select 'Sway' or 'Ubuntu' (GNOME)"
