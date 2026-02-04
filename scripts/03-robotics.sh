#!/bin/bash
################################################################################
# Module 03: Robotics (ROS 2 Jazzy)
# - ROS 2 Jazzy Jalisco
# - MoveIt 2
# - Gazebo
# - micro-ROS for ESP32
# - Isaac Sim dependencies
################################################################################

set -e

echo "Installing ROS 2 Jazzy and robotics tools..."

# Add ROS 2 repository
echo "Adding ROS 2 repository..."
sudo curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key -o /usr/share/keyrings/ros-archive-keyring.gpg

echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(. /etc/os-release && echo $UBUNTU_CODENAME) main" | \
    sudo tee /etc/apt/sources.list.d/ros2.list > /dev/null

sudo apt update

# Install ROS 2 Jazzy desktop
echo "Installing ROS 2 Jazzy desktop..."
sudo apt install -y \
    ros-jazzy-desktop \
    ros-dev-tools \
    python3-colcon-common-extensions \
    python3-rosdep \
    python3-vcstool

# Initialize rosdep
echo "Initializing rosdep..."
sudo rosdep init || true
rosdep update

# Install MoveIt 2
echo "Installing MoveIt 2..."
sudo apt install -y \
    ros-jazzy-moveit \
    ros-jazzy-moveit-ros \
    ros-jazzy-moveit-servo

# Install Gazebo
echo "Installing Gazebo..."
sudo apt install -y \
    ros-jazzy-gazebo-ros-pkgs \
    ros-jazzy-gazebo-ros2-control \
    gazebo

# Install additional ROS 2 packages
echo "Installing additional ROS 2 packages..."
sudo apt install -y \
    ros-jazzy-rviz2 \
    ros-jazzy-rqt \
    ros-jazzy-rqt-common-plugins \
    ros-jazzy-robot-state-publisher \
    ros-jazzy-joint-state-publisher \
    ros-jazzy-xacro

# Install Isaac Sim dependencies
echo "Installing Isaac Sim dependencies..."
sudo apt install -y \
    libvulkan1 \
    libxcb-xinerama0 \
    libxcb-xinput0 \
    libxcb-xkb1 \
    libxkbcommon-x11-0

# micro-ROS for ESP32 development
echo "Installing micro-ROS tools..."
sudo apt install -y \
    ros-jazzy-micro-ros-setup

# Create ROS 2 workspace
echo "Creating ROS 2 workspace..."
mkdir -p ~/ros2_ws/src
cd ~/ros2_ws
colcon build --symlink-install

# Add ROS 2 to bashrc
if ! grep -q "source /opt/ros/jazzy/setup.bash" ~/.bashrc; then
    cat << 'EOF' >> ~/.bashrc

# ROS 2 Jazzy setup
source /opt/ros/jazzy/setup.bash
source ~/ros2_ws/install/setup.bash

# ROS 2 aliases
alias cw='cd ~/ros2_ws'
alias cb='cd ~/ros2_ws && colcon build --symlink-install'
alias cs='source ~/ros2_ws/install/setup.bash'
EOF
fi

echo "✓ ROS 2 Jazzy setup complete"
echo ""
echo "ROS 2 workspace created at: ~/ros2_ws"
echo "Run 'source ~/.bashrc' to activate ROS 2"
