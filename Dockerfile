FROM ubuntu:latest

RUN apt-get update && \
    apt-get install -y \
    build-essential \
    cmake \
    git \
    wget \
    curl \
    ca-certificates \
    python3 \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /opt
RUN git clone https://github.com/pjreddie/darknet && \
    cd darknet && \
    make && \
WORKDIR /opt/darknet
RUN git clone https://data.pjreddie.com/files/yolov3.weights
RUN ldconfig
WORKDIR /root
ENTRYPOINT ["wooin"]
