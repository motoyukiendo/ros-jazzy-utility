#!/bin/bash

CURRENT_DIR=`pwd`

cd `dirname $0`
SCRIPTS_DIR=`pwd`
DIR=`dirname ${SCRIPTS_DIR}`

cd ${SCRIPTS_DIR}
mkdir -p ${SCRIPTS_DIR}/cuda
cd ${SCRIPTS_DIR}/cuda

if [ $(uname -m) = 'x86_64' ]
    then
        # 13.2
        wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
        sudo dpkg -i cuda-keyring_1.1-1_all.deb
        sudo apt update && sudo apt install -y cuda-toolkit-13-2 && rm -rf /var/lib/apt/lists/*
    fi

if [ $(uname -m) = 'aarch64' ] || [ $(uname -m) = 'arm64' ]
    then
        # 13.2
        wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/sbsa/cuda-keyring_1.1-1_all.deb
        sudo dpkg -i cuda-keyring_1.1-1_all.deb
        sudo apt update && sudo apt install -y cuda-toolkit-13-2 && rm -rf /var/lib/apt/lists/*
    fi
