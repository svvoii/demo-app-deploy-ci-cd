#!/bin/bash

# Test Docker images locally before pushing
set -e

IMAGE_NAME="iot-app-test"

echo "Building v1 locally..."
cp app-v1.py app.py
docker build -t $IMAGE_NAME:v1 .

echo ""
echo "Building v2 locally..."
cp app-v2.py app.py
docker build -t $IMAGE_NAME:v2 .

# echo ""
# echo "Restoring app.py..."
# cp app-v1.py app.py

echo ""
echo "Images built successfully!"
echo ""
echo "Testing v1..."
echo "Starting container on port 8888..."
docker run -d --name iot-test-v1 -p 8888:8888 $IMAGE_NAME:v1

echo "Waiting for app to start..."
sleep 3

echo ""
echo "Testing v1 endpoints:"
echo "  Homepage: http://localhost:8888"
curl -s http://localhost:8888/health | jq .
echo ""

echo "Press Enter to stop v1 and test v2..."
read

docker stop iot-test-v1
docker rm iot-test-v1

echo ""
echo "Testing v2..."
echo "Starting container on port 8888..."
docker run -d --name iot-test-v2 -p 8888:8888 $IMAGE_NAME:v2

echo "Waiting for app to start..."
sleep 3

echo ""
echo "Testing v2 endpoints:"
echo "  Homepage: http://localhost:8888"
curl -s http://localhost:8888/health | jq .
echo ""
echo "  Metrics endpoint (NEW in v2):"
curl -s http://localhost:8888/metrics | jq .
echo ""

echo "Test complete!"
echo ""
echo "Open in browser: http://localhost:8888"
echo "   (You should see GREEN theme for v2)"
echo ""
echo "Press Enter to stop and cleanup..."
read

docker stop iot-test-v2
docker rm iot-test-v2

echo ""
echo "Cleanup complete!"
echo ""
echo "To build and push to Docker Hub, run:"
echo "  ./build-and-push-multiarch.sh <your-dockerhub-username>"
