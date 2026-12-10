
#!/bin/bash
set -euo pipefail

CURRENT_DIR=`pwd`

cd `dirname $0`
SCRIPTS_DIR=`pwd`
DIR=`dirname ${SCRIPTS_DIR}`

SDK_FILE="NVIDIA-OptiX-SDK-7.2.0-linux64-x86_64.sh"

cd ${SCRIPTS_DIR}

if [ -f ${SCRIPTS_DIR}/${SDK_FILE} ]; then
    echo "OptiX SDK installer already exists."
    exit 0
fi

echo "Please download the OptiX SDK 7.2.0 from NVIDIA:"
echo "https://developer.nvidia.com/designworks/optix/downloads/legacy"

echo
echo "Place the downloaded file here:"
echo "${SCRIPTS_DIR}/${SDK_FILE}"

read -r -p "Press Enter after downloading the file..."

if [ ! -f ${SCRIPTS_DIR}/${SDK_FILE} ]; then
    echo "ERROR: SDK installer not found."
    exit 1
fi

echo "OptiX SDK installer found."
