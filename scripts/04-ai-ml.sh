#!/bin/bash
################################################################################
# Module 04: AI/ML Development
# - CUDA Toolkit 12.6
# - cuDNN & TensorRT
# - PyTorch (CUDA 12.1)
# - TensorFlow
# - OpenCV with CUDA support
# - ML libraries
################################################################################

set -e

echo "Installing AI/ML development stack..."

# Install CUDA Toolkit 12.6
echo "Installing CUDA Toolkit 12.6..."
wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i cuda-keyring_1.1-1_all.deb
rm cuda-keyring_1.1-1_all.deb

sudo apt update
sudo apt install -y cuda-toolkit-12-6

# Install cuDNN
echo "Installing cuDNN..."
sudo apt install -y \
    libcudnn9-cuda-12 \
    libcudnn9-dev-cuda-12

# Install TensorRT
echo "Installing TensorRT..."
sudo apt install -y \
    tensorrt \
    python3-libnvinfer \
    python3-libnvinfer-dev

# Add CUDA to path
if ! grep -q "CUDA" ~/.bashrc; then
    cat << 'EOF' >> ~/.bashrc

# CUDA
export PATH=/usr/local/cuda/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda/lib64:$LD_LIBRARY_PATH
export CUDA_HOME=/usr/local/cuda
EOF
fi

# Activate CUDA paths for this session
export PATH=/usr/local/cuda/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda/lib64:$LD_LIBRARY_PATH
export CUDA_HOME=/usr/local/cuda

# Install Python development tools
echo "Installing Python development tools..."
sudo apt install -y \
    python3-pip \
    python3-dev \
    python3-venv \
    python3-wheel \
    python3-setuptools

# Create virtual environments directory
mkdir -p ~/ml-env

# Create PyTorch environment
echo "Creating PyTorch virtual environment..."
python3 -m venv ~/ml-env/torch-env
source ~/ml-env/torch-env/bin/activate

pip install --upgrade pip setuptools wheel

# Install PyTorch with CUDA 12.1
echo "Installing PyTorch with CUDA 12.1..."
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# Install ML libraries
echo "Installing ML libraries..."
pip install \
    numpy \
    pandas \
    scikit-learn \
    scipy \
    matplotlib \
    seaborn \
    plotly \
    transformers \
    diffusers \
    accelerate \
    datasets \
    tokenizers \
    stable-baselines3 \
    gymnasium \
    tensorboard

deactivate

# Create TensorFlow environment
echo "Creating TensorFlow virtual environment..."
python3 -m venv ~/ml-env/tf-env
source ~/ml-env/tf-env/bin/activate

pip install --upgrade pip setuptools wheel

# Install TensorFlow
echo "Installing TensorFlow..."
pip install tensorflow[and-cuda]

# Install additional ML tools
pip install \
    numpy \
    pandas \
    scikit-learn \
    scipy \
    matplotlib \
    seaborn \
    jupyter \
    jupyterlab

deactivate

# Install Jupyter Lab globally
echo "Installing Jupyter Lab..."
pip3 install --user --break-system-packages \
    jupyterlab \
    ipywidgets \
    jupyter-server-proxy

# Build OpenCV from source with CUDA support
echo "Building OpenCV with CUDA support..."
cd ~
mkdir -p opencv_build && cd opencv_build

# Install OpenCV dependencies
sudo apt install -y \
    cmake \
    build-essential \
    pkg-config \
    libjpeg-dev \
    libpng-dev \
    libtiff-dev \
    libavcodec-dev \
    libavformat-dev \
    libswscale-dev \
    libv4l-dev \
    libxvidcore-dev \
    libx264-dev \
    libgtk-3-dev \
    libatlas-base-dev \
    gfortran \
    python3-dev

# Download OpenCV
wget -O opencv.zip https://github.com/opencv/opencv/archive/4.9.0.zip
wget -O opencv_contrib.zip https://github.com/opencv/opencv_contrib/archive/4.9.0.zip
unzip opencv.zip
unzip opencv_contrib.zip

cd opencv-4.9.0
mkdir -p build && cd build

# Configure OpenCV with CUDA
cmake -D CMAKE_BUILD_TYPE=RELEASE \
    -D CMAKE_INSTALL_PREFIX=/usr/local \
    -D OPENCV_EXTRA_MODULES_PATH=../../opencv_contrib-4.9.0/modules \
    -D WITH_CUDA=ON \
    -D WITH_CUDNN=ON \
    -D CUDA_ARCH_BIN=8.9 \
    -D ENABLE_FAST_MATH=ON \
    -D CUDA_FAST_MATH=ON \
    -D WITH_CUBLAS=ON \
    -D WITH_TBB=ON \
    -D WITH_V4L=ON \
    -D WITH_QT=OFF \
    -D WITH_OPENGL=ON \
    -D OPENCV_GENERATE_PKGCONFIG=ON \
    -D OPENCV_ENABLE_NONFREE=ON \
    -D BUILD_EXAMPLES=OFF \
    ..

# Build (this takes ~30 minutes)
echo "Building OpenCV (this will take ~30 minutes)..."
make -j$(nproc)
sudo make install
sudo ldconfig

# Clean up
cd ~
rm -rf opencv_build

# Add ML environment aliases to bashrc
if ! grep -q "torch-env" ~/.bashrc; then
    cat << 'EOF' >> ~/.bashrc

# ML environments
alias torch-env='source ~/ml-env/torch-env/bin/activate'
alias tf-env='source ~/ml-env/tf-env/bin/activate'
EOF
fi

echo "✓ AI/ML stack installation complete"
echo ""
echo "Virtual environments created:"
echo "  PyTorch: ~/ml-env/torch-env (activate with 'torch-env')"
echo "  TensorFlow: ~/ml-env/tf-env (activate with 'tf-env')"
echo ""
echo "OpenCV 4.9.0 built with CUDA support (compute capability 8.9 for RTX 5060)"
echo "Jupyter Lab installed"
