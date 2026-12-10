#!/bin/bash

CURRENT_DIR=`pwd`

cd `dirname $0`
SCRIPTS_DIR=`pwd`
DIR=`dirname ${SCRIPTS_DIR}`

cd ${SCRIPTS_DIR}
mkdir -p ${SCRIPTS_DIR}/rgl-gazebo-plugin
cd ${SCRIPTS_DIR}/rgl-gazebo-plugin

# wget https://github.com/RobotecAI/RGLGazeboPlugin/releases/download/v0.2.0-harmonic/RGLGazeboPlugin_ubuntu24.zip
# unzip ./RGLGazeboPlugin_ubuntu24.zip

# sudo cp ./RGLServerPlugin/libRobotecGPULidar.so /opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins
# sudo cp ./RGLServerPlugin/libRGLServerPluginInstance.so /opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins
# sudo cp ./RGLServerPlugin/libRGLServerPluginManager.so /opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins
# sudo cp ./RGLVisualize/libRGLVisualize.so /opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins/gui

export PATH=/usr/local/cuda/bin:${PATH}
export LD_LIBRARY_PATH=/usr/local/cuda/lib64:${LD_LIBRARY_PATH}

cd ${SCRIPTS_DIR}
cp ./NVIDIA-OptiX-SDK-7.2.0-linux64-x86_64.sh ${SCRIPTS_DIR}/rgl-gazebo-plugin/

cd ${SCRIPTS_DIR}/rgl-gazebo-plugin
chmod +x ./NVIDIA-OptiX-SDK-7.2.0-linux64-x86_64.sh

cd ${SCRIPTS_DIR}/rgl-gazebo-plugin
git clone -b main 'https://github.com/RobotecAI/RobotecGPULidar.git'
cd ${SCRIPTS_DIR}/rgl-gazebo-plugin/RobotecGPULidar
git checkout -B main e03496bdf93b92d3cb83f66d008c5ff07a2b6e5e

cd ${SCRIPTS_DIR}/rgl-gazebo-plugin
git clone -b main 'https://github.com/RobotecAI/RGLGazeboPlugin.git'
cd ${SCRIPTS_DIR}/rgl-gazebo-plugin/RGLGazeboPlugin
git checkout -B main 07b5f2ed244c9cfbd5ef12066d1c3e47f5eedbc6

cd ${SCRIPTS_DIR}/rgl-gazebo-plugin
./NVIDIA-OptiX-SDK-7.2.0-linux64-x86_64.sh --skip-license --include-subdir NVIDIA-OptiX-SDK-7.2.0-linux64-x86_64

export OptiX_INSTALL_DIR=${SCRIPTS_DIR}/rgl-gazebo-plugin/NVIDIA-OptiX-SDK-7.2.0-linux64-x86_64

cd ${SCRIPTS_DIR}/rgl-gazebo-plugin/RobotecGPULidar
./setup.py --install-deps
./setup.py

cd ${SCRIPTS_DIR}/rgl-gazebo-plugin/RGLGazeboPlugin
mkdir build && cd build
cmake \
    -DRGL_CUSTOM_LIBRARY_PATH="${SCRIPTS_DIR}/rgl-gazebo-plugin/RobotecGPULidar/build/lib/libRobotecGPULidar.so" \
    -DRGL_CUSTOM_API_HEADER_PATH="${SCRIPTS_DIR}/rgl-gazebo-plugin/RobotecGPULidar/include" \
    ..
make -j

sudo cp ${SCRIPTS_DIR}/rgl-gazebo-plugin/RGLGazeboPlugin/build/external/RobotecGPULidar/lib/libRobotecGPULidar.so /opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins
sudo cp ${SCRIPTS_DIR}/rgl-gazebo-plugin/RGLGazeboPlugin/build/RGLServerPlugin/libRGLServerPluginInstance.so /opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins
sudo cp ${SCRIPTS_DIR}/rgl-gazebo-plugin/RGLGazeboPlugin/build/RGLServerPlugin/libRGLServerPluginManager.so /opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins
sudo cp ${SCRIPTS_DIR}/rgl-gazebo-plugin/RGLGazeboPlugin/build/RGLVisualize/libRGLVisualize.so /opt/ros/jazzy/opt/gz_sim_vendor/lib/gz-sim-8/plugins/gui
