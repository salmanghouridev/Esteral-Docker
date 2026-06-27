# Use Debian 12 as the base image (lightweight and multi-platform compatible)
FROM debian:12-slim

# Prevent interactive prompts during apt-get
ENV DEBIAN_FRONTEND=noninteractive

# Install system build tools and dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    cmake \
    git \
    libexpat1-dev \
    flex \
    bison \
    ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Set up working directory for building the compiler
WORKDIR /src

# Clone the CMake-compatible Columbia Esterel Compiler (CEC) repository
RUN git clone https://github.com/dilawar/cec-esteral.git .

# Create build directory, compile and install
RUN mkdir build && cd build && \
    cmake -DCMAKE_BUILD_TYPE=Release .. && \
    make -j$(nproc) && \
    make install && \
    ldconfig

# Set environment variables for shared libraries
ENV LD_LIBRARY_PATH=/usr/local/lib:${LD_LIBRARY_PATH}

# Clean up compiler source code to keep the image slim
WORKDIR /workspace
RUN rm -rf /src

# Set the default shell and command
SHELL ["/bin/bash", "-c"]
CMD ["/bin/bash"]
