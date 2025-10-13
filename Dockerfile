# Use the official Orthanc image as base
FROM ubuntu:20.04 AS build

ENV DEBIAN_FRONTEND noninteractive

# Copy your modified Orthanc source code
RUN apt update && apt install -y build-essential cmake git mercurial uuid-dev libcurl4-openssl-dev liblua5.1-0-dev libgtest-dev libpng-dev libdcmtk-dev libjpeg-dev zlib1g-dev libboost-all-dev libsqlite3-dev libssl-dev libjsoncpp-dev libpugixml-dev unzip doxygen && rm -rf /var/lib/apt/lists/*

COPY . /Orthanc

WORKDIR Orthanc

RUN mkdir build && cd build && cmake ../OrthancServer \
     -DCMAKE_BUILD_TYPE=Release \
     -DSTANDALONE_BUILD=ON \
     -DSTATIC_BUILD=ON \
     -DALLOW_DOWNLOADS=ON && \
     make -j$(nproc)

# FROM orthancteam/orthanc:25.8.1
# 
# COPY --from=build /Orthanc/build/Orthanc /usr/local/bin/
