#!/bin/bash
################################################################################
# Module 06: Development Tools
# - VS Code with extensions
# - Docker + NVIDIA Container Toolkit
# - Modern CLI tools
# - Programming languages
################################################################################

set -e

echo "Installing development tools..."

# Install VS Code
echo "Installing VS Code..."
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
sudo install -D -o root -g root -m 644 packages.microsoft.gpg /etc/apt/keyrings/packages.microsoft.gpg

echo "deb [arch=amd64,arm64,armhf signed-by=/etc/apt/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" | \
    sudo tee /etc/apt/sources.list.d/vscode.list > /dev/null

rm -f packages.microsoft.gpg

sudo apt update
sudo apt install -y code

# Install VS Code extensions
code --install-extension ms-python.python
code --install-extension ms-vscode.cpptools
code --install-extension ms-azuretools.vscode-docker
code --install-extension ms-toolsai.jupyter
code --install-extension ms-iot.vscode-ros
code --install-extension eamodio.gitlens
code --install-extension PKief.material-icon-theme
code --install-extension GitHub.copilot

# Install Docker
echo "Installing Docker..."
sudo apt install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt update
sudo apt install -y \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin

# Add user to docker group
sudo usermod -aG docker $USER

# Install NVIDIA Container Toolkit
echo "Installing NVIDIA Container Toolkit..."
curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg

curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | \
  sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | \
  sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list

sudo apt update
sudo apt install -y nvidia-container-toolkit

# Configure Docker to use NVIDIA runtime
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker

# Install modern CLI tools
echo "Installing modern CLI tools..."

# ripgrep (better grep)
sudo apt install -y ripgrep

# fd (better find)
sudo apt install -y fd-find
ln -sf $(which fdfind) ~/.local/bin/fd

# bat (better cat)
sudo apt install -y bat
ln -sf /usr/bin/batcat ~/.local/bin/bat

# eza (better ls)
sudo apt install -y eza

# fzf (fuzzy finder)
sudo apt install -y fzf

# lazygit
LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
tar xf lazygit.tar.gz lazygit
sudo install lazygit /usr/local/bin
rm lazygit lazygit.tar.gz

# zoxide (better cd)
curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash

# Install programming languages
echo "Installing programming languages..."

# Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
source $HOME/.cargo/env

# Node.js LTS
curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
sudo apt install -y nodejs

# Go
GO_VERSION=1.21.5
wget https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz
sudo rm -rf /usr/local/go
sudo tar -C /usr/local -xzf go${GO_VERSION}.linux-amd64.tar.gz
rm go${GO_VERSION}.linux-amd64.tar.gz

# Git configuration
echo "Configuring Git..."
git config --global init.defaultBranch main
git lfs install

# Install tmux
echo "Installing tmux..."
sudo apt install -y tmux

# Create tmux config
cat << 'EOF' > ~/.tmux.conf
# Enable mouse support
set -g mouse on

# Set prefix to Ctrl-Space
unbind C-b
set -g prefix C-Space
bind C-Space send-prefix

# Split panes using | and -
bind | split-window -h
bind - split-window -v
unbind '"'
unbind %

# Reload config
bind r source-file ~/.tmux.conf

# Start windows and panes at 1
set -g base-index 1
setw -g pane-base-index 1

# Enable true color
set -g default-terminal "screen-256color"
set -ga terminal-overrides ",*256col*:Tc"
EOF

# Install additional development tools
sudo apt install -y \
    postman \
    dbeaver-ce \
    meld

# Add development aliases
if ! grep -q "Modern CLI aliases" ~/.bashrc; then
    cat << 'EOF' >> ~/.bashrc

# Modern CLI aliases
alias ll='eza -la --icons --git'
alias ls='eza'
alias cat='bat'
alias find='fd'
alias grep='rg'
alias cd='z'

# Go
export PATH=$PATH:/usr/local/go/bin
export PATH=$PATH:$(go env GOPATH)/bin

# Rust
source "$HOME/.cargo/env"
EOF
fi

echo "✓ Development tools installation complete"
echo ""
echo "Installed:"
echo "  - VS Code with extensions (Python, C++, Docker, ROS, etc.)"
echo "  - Docker + NVIDIA Container Toolkit"
echo "  - Modern CLI tools (ripgrep, fd, bat, eza, fzf, lazygit, zoxide)"
echo "  - Programming languages (Rust, Node.js, Go)"
echo "  - tmux"
echo ""
echo "Note: Log out and back in for docker group membership to take effect"
