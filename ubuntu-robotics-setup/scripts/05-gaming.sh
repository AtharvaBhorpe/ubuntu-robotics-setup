#!/bin/bash
################################################################################
# Module 05: Gaming Setup
# - Steam
# - Lutris
# - GameMode
# - MangoHud
# - Wine/Proton
################################################################################

set -e

echo "Installing gaming stack..."

# Enable 32-bit architecture
echo "Enabling 32-bit architecture..."
sudo dpkg --add-architecture i386
sudo apt update

# Install Steam
echo "Installing Steam..."
sudo apt install -y steam steam-devices

# Install Lutris
echo "Installing Lutris..."
sudo apt install -y lutris

# Install GameMode (automatic CPU governor for gaming)
echo "Installing GameMode..."
sudo apt install -y gamemode

# Install MangoHud (FPS overlay)
echo "Installing MangoHud..."
sudo apt install -y mangohud

# Install Wine staging
echo "Installing Wine staging..."
sudo mkdir -pm755 /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/winehq-archive.key https://dl.winehq.org/wine-builds/winehq.key

sudo wget -NP /etc/apt/sources.list.d/ https://dl.winehq.org/wine-builds/ubuntu/dists/noble/winehq-noble.sources

sudo apt update
sudo apt install -y --install-recommends winehq-staging

# Install Proton GE (via ProtonUp-Qt)
echo "Installing ProtonUp-Qt..."
pip3 install --user --break-system-packages protonup-qt

# Install Discord
echo "Installing Discord..."
wget -O discord.deb "https://discord.com/api/download?platform=linux&format=deb"
sudo dpkg -i discord.deb
sudo apt install -f -y
rm discord.deb

# Install OBS Studio
echo "Installing OBS Studio..."
sudo add-apt-repository -y ppa:obsproject/obs-studio
sudo apt update
sudo apt install -y obs-studio

# Gaming dependencies
sudo apt install -y \
    mesa-vulkan-drivers \
    mesa-vulkan-drivers:i386 \
    libvulkan1 \
    libvulkan1:i386 \
    vulkan-tools

# Create gaming scripts
mkdir -p ~/.local/bin

# Gaming mode on/off scripts (CPU governor control)
cat << 'EOF' > ~/.local/bin/gaming-mode-on
#!/bin/bash
# Switch to performance mode for gaming
echo performance | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor
echo "Gaming mode ON - CPU set to performance"
EOF

cat << 'EOF' > ~/.local/bin/gaming-mode-off
#!/bin/bash
# Switch back to powersave mode
echo powersave | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor
echo "Gaming mode OFF - CPU set to powersave"
EOF

chmod +x ~/.local/bin/gaming-mode-on
chmod +x ~/.local/bin/gaming-mode-off

# Add gaming aliases to bashrc
if ! grep -q "game-on" ~/.bashrc; then
    cat << 'EOF' >> ~/.bashrc

# Gaming shortcuts
alias game-on='gaming-mode-on'
alias game-off='gaming-mode-off'
EOF
fi

echo "✓ Gaming stack installation complete"
echo ""
echo "Installed:"
echo "  - Steam (with Proton)"
echo "  - Lutris (for GOG, Epic, etc.)"
echo "  - GameMode (automatic CPU governor)"
echo "  - MangoHud (FPS overlay)"
echo "  - Wine staging"
echo "  - Discord"
echo "  - OBS Studio"
echo ""
echo "Gaming tips:"
echo "  - Use 'game-on' to enable performance mode"
echo "  - Use 'game-off' to return to powersave mode"
echo "  - Launch games with: gamemoderun mangohud %command%"
echo "  - Install Proton GE via ProtonUp-Qt GUI"
