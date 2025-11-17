#!/bin/bash
set -e

if [ -z "$1" ]; then
  echo "Usage: docker run <image> <IMAGE_URL>"
  exit 1
fi

IMAGE_URL="$1"
IMAGE_FILE="input.jpg"

cd /opt/darknet

echo "Downloading image from: $IMAGE_URL"
curl -L "$IMAGE_URL" -o "$IMAGE_FILE"

echo "Running YOLOv3 detection..."
./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights "$IMAGE_FILE" -dont_show -ext_output
