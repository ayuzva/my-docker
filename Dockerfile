FROM nvidia/cuda:13.3.1-cudnn-devel-ubuntu22.04

# Avoid prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Update package lists and install Python + Pip
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    python3-pip \
    python-is-python3 \
    # Neeeded for OpenCV
    libxcb1 \
    libgl1 \
    libglib2.0-0 \
    # Needed for C++ dev
    cmake \
    build-essential \
    gdb \
    gdbserver \
    # Needed for git (fetch content)
    curl \
    git \
    git-lfs \
    openssh-client \
    # Needed for opengl dev
    libwayland-dev \
    wayland-protocols \
    pkg-config \
    mesa-utils \
    libglu1-mesa-dev \
    freeglut3-dev \
    mesa-common-dev \
    libglew-dev \
    libglfw3-dev \
    libglm-dev \
    libx11-dev \
    libxrandr-dev \
    libxi-dev \
    libxcursor-dev \
    libxinerama-dev \
    libxkbcommon-dev \
    libxkbcommon-x11-dev \
    # Needed for Emscripten
    ninja-build \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip uv
COPY requirements.txt /tmp/requirements.txt
RUN uv pip install --system --no-cache-dir -r /tmp/requirements.txt
RUN rm -f /tmp/requirements.txt

# 2. Clone and install Emscripten SDK
WORKDIR /opt
RUN git clone https://github.com/emscripten-core/emsdk.git && \
    cd emsdk && \
    ./emsdk install latest && \
    ./emsdk activate latest
ENV EMSDK=/opt/emsdk
ENV PATH="/opt/emsdk:/opt/emsdk/upstream/emscripten:${PATH}"
