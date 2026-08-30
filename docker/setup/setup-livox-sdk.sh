#!/bin/bash

CURRENT_DIR=`pwd`

cd `dirname $0`
SCRIPTS_DIR=`pwd`
DIR=`dirname ${SCRIPTS_DIR}`

cd ${SCRIPTS_DIR}
mkdir -p ${SCRIPTS_DIR}/livox-sdk
cd ${SCRIPTS_DIR}/livox-sdk

sudo apt update && sudo apt install -y cmake && rm -rf /var/lib/apt/lists/*

git clone -b master https://github.com/Livox-SDK/Livox-SDK2.git
cd ${SCRIPTS_DIR}/livox-sdk/Livox-SDK2
git checkout -B master 08f523c930b2f0ba1e98a6afaa8d7476bf479908

mkdir build
cd build
cmake .. && make -j1
sudo make install
