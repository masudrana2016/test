#!/bin/bash

# ------------------------------
# Python 3.9 Installer for Kali
# ------------------------------

PYTHON_VERSION="3.9.18"

# Check if python3.9 exists
if command -v python3.9 &> /dev/null
then
    echo "Python 3.9 is already installed."
else
    echo "Python 3.9 not found. Installing dependencies..."
    
    sudo apt update
    sudo apt install -y build-essential libssl-dev zlib1g-dev \
    libncurses5-dev libncursesw5-dev libreadline-dev libsqlite3-dev \
    libgdbm-dev libdb5.3-dev libbz2-dev libexpat1-dev liblzma-dev \
    tk-dev wget curl llvm libffi-dev

    echo "Downloading Python $PYTHON_VERSION source..."
    cd /usr/src || exit
    sudo wget https://www.python.org/ftp/python/$PYTHON_VERSION/Python-$PYTHON_VERSION.tgz
    sudo tar xzf Python-$PYTHON_VERSION.tgz
    cd Python-$PYTHON_VERSION || exit

    echo "Building and installing Python $PYTHON_VERSION..."
    sudo ./configure --enable-optimizations
    sudo make -j$(nproc)
    sudo make altinstall

    echo "Python $PYTHON_VERSION installed successfully."
fi

# Set python3.9 as default python3
echo "Updating alternatives to make python3.9 default..."
sudo update-alternatives --install /usr/bin/python3 python3 /usr/local/bin/python3.9 2
sudo update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3 1
sudo update-alternatives --config python3

# Verify
echo "Current default python3 version:"
python3 --version
