FROM ros:jazzy

ARG UID
ARG GID
ARG USER_NAME
ARG GID_AUDIO
ARG GID_DIALOUT
ARG GID_VIDEO
ARG GID_RENDER
ARG GID_I2C
ARG BUILD_WITH_CUDA

SHELL ["/bin/bash", "-c"]

COPY /setup /home/setup
WORKDIR /home/setup

RUN if [ -n "${GID_AUDIO}" ] ; then groupadd -f -g ${GID_AUDIO} audio ; fi
RUN if [ -n "${GID_DIALOUT}" ] ; then groupadd -f -g ${GID_DIALOUT} dialout ; fi
RUN if [ -n "${GID_VIDEO}" ] ; then groupadd -f -g ${GID_VIDEO} video ; fi
RUN if [ -n "${GID_RENDER}" ] ; then groupadd -f -g ${GID_RENDER} render ; fi
RUN if [ -n "${GID_I2C}" ] ; then groupadd -f -g ${GID_I2C} i2c ; fi

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive \
    apt-get install -y --no-install-recommends \
    tzdata \
    && rm -rf /var/lib/apt/lists/*
ENV TZ=Asia/Tokyo

RUN apt-get update && apt-get install -y --no-install-recommends \
    sudo \
    nano \
    iputils-ping \
    net-tools \
    iproute2 \
    traceroute \
    zip \
    unzip \
    psmisc \
    wget \
    git \
    cmake \
    software-properties-common \
    python3-pip \
    python3-serial \
    python3-pykdl \
    python3-smbus \
    python3-tqdm \
    python3-requests \
    udev \
    libgeographiclib-dev \
    libqt5svg5-dev \
    terminator \
    i2c-tools \
    libapr1-dev \
    gfortran \
    usbutils \
    && rm -rf /var/lib/apt/lists/*

RUN if [ ${BUILD_WITH_CUDA} = ON ] ; \
    then \
        ./setup-cuda.sh ; \
    fi

RUN apt-get update && apt-get install -y --no-install-recommends \
    ros-jazzy-desktop \
    ros-dev-tools \
    && rm -rf /var/lib/apt/lists/*

RUN apt-get update && apt-get install -y --no-install-recommends \
    ros-jazzy-rmw-cyclonedds-cpp \
    ros-jazzy-rosbag2-storage-mcap \
    ros-jazzy-rqt-tf-tree \
    ros-jazzy-rqt-robot-steering \
    ros-jazzy-xacro \
    ros-jazzy-camera-info-manager \
    ros-jazzy-launch-pytest \
    ros-jazzy-joint-state-publisher-gui \
    ros-jazzy-joy-linux \
    ros-jazzy-joy-linux-dbgsym \
    ros-jazzy-imu-tools \
    ros-jazzy-image-transport \
    ros-jazzy-image-transport-plugins \
    ros-jazzy-pointcloud-to-laserscan \
    ros-jazzy-depthimage-to-laserscan \
    ros-jazzy-pcl-ros \
    ros-jazzy-geographic-msgs \
    ros-jazzy-geometry2 \
    ros-jazzy-tf2-ros \
    ros-jazzy-tf2-geometry-msgs \
    ros-jazzy-plotjuggler-ros \
    ros-jazzy-topic-tools \
    ros-jazzy-urdf-tutorial \
    && rm -rf /var/lib/apt/lists/*

# Graphics Library Framework
RUN apt-get update && apt-get install -y --no-install-recommends \
    libglfw3 \
    libglfw3-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Gazebo Harmonic
RUN if [ $(uname -m) = 'x86_64' ] ; \
    then \
        curl https://packages.osrfoundation.org/gazebo.gpg --output /usr/share/keyrings/pkgs-osrf-archive-keyring.gpg ; \
        bash -c 'echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/pkgs-osrf-archive-keyring.gpg] http://packages.osrfoundation.org/gazebo/ubuntu-stable $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/gazebo-stable.list > /dev/null' ; \
        apt-get update && apt-get install -y --no-install-recommends \
        gz-harmonic \
        ros-jazzy-ros-gz \
        && rm -rf /var/lib/apt/lists/* ; \
    else \
        echo "not install Gazebo Harmonic" ; \
    fi

RUN if [ $(uname -m) = 'x86_64' ] && [ ${BUILD_WITH_CUDA} = ON ] ; \
    then \
        ./setup-rgl-gazebo-plugin.sh ; \
    fi

# navigation2
RUN apt-get update && apt-get install -y --no-install-recommends \
    # ros-jazzy-behaviortree-cpp-v3 \
    ros-jazzy-behaviortree-cpp \
    ros-jazzy-bond \
    ros-jazzy-bondcpp \
    ros-jazzy-test-msgs \
    ros-jazzy-backward-ros \
    ros-jazzy-ompl \
    # ros-jazzy-robot-localization \
    ros-jazzy-nav2-minimal-tb3-sim \
    python3-zmq  \
    lcov  \
    libceres-dev  \
    libxtensor-dev  \
    libomp-dev  \
    libxsimd-dev  \
    libgraphicsmagick++1-dev  \
    graphicsmagick-libmagick-dev-compat  \
    python3-transforms3d  \
    libnanoflann-dev  \
    && rm -rf /var/lib/apt/lists/*

# ublox
RUN apt-get update && apt-get install -y --no-install-recommends \
    libasio-dev \
    ros-jazzy-nmea-msgs \
    ros-jazzy-rtcm-msgs \
    && rm -rf /var/lib/apt/lists/*

# librealsense2
RUN if [ ${BUILD_WITH_CUDA} = ON ] ; \
    then \
        ./setup-librealsense.sh ; \
    fi
RUN if [ ${BUILD_WITH_CUDA} = OFF ] ; \
    then \
        apt-get update && apt-get install -y --no-install-recommends \
        ros-jazzy-librealsense2 \
        && rm -rf /var/lib/apt/lists/* ; \
    fi

# livox-sdk2
RUN ./setup-livox-sdk.sh

# glim
RUN ./setup-glim.sh

# pip
# RUN pip install --break-system-packages \
RUN pip install --break-system-packages --ignore-installed numpy \
    mcap-ros2-support \
    fiona \
    pandas \
    geopandas

#RUN apt-get upgrade

RUN userdel -r ubuntu
RUN groupadd -g ${GID} ${USER_NAME}
RUN useradd -m -u ${UID} -g ${GID} ${USER_NAME}
RUN echo "${USER_NAME}:${USER_NAME}" | chpasswd
RUN adduser ${USER_NAME} sudo

# RUN echo "${USER_NAME} ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
RUN echo "${USER_NAME} ALL=(ALL:ALL) ALL" > /etc/sudoers.d/${USER_NAME} && chmod 0440 /etc/sudoers.d/${USER_NAME}

RUN usermod -a -G audio ${USER_NAME}
RUN usermod -a -G dialout ${USER_NAME}
RUN usermod -a -G video ${USER_NAME}
RUN usermod -a -G render ${USER_NAME}
RUN usermod -a -G i2c ${USER_NAME}

USER ${USER_NAME}

WORKDIR /home/${USER_NAME}

RUN if [ ${BUILD_WITH_CUDA} = ON ] ; \
    then \
        echo '' >> ~/.bashrc ; \
        echo 'export PATH=/usr/local/cuda/bin:${PATH}' >> ~/.bashrc ; \
        echo 'export LD_LIBRARY_PATH=/usr/local/cuda/lib64:${LD_LIBRARY_PATH}' >> ~/.bashrc ; \
    fi

COPY --chown=${USER_NAME}:${USER_NAME} /setup/cyclonedds.xml ./

RUN echo '' >> ~/.bashrc
RUN echo 'source /opt/ros/jazzy/setup.bash' >> ~/.bashrc
RUN source ~/.bashrc
