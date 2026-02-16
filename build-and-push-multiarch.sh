#!/bin/bash

# Build and push multi-platform Docker images for v1 and v2
# Supports both ARM64 (Mac M1) and AMD64 (Ubuntu/Intel)
# Usage: ./build-and-push-multiarch.sh <your-dockerhub-username>

set -e

# !!! PASS DOCKERHUB USERNAME AS ARGUMENT !!!
if [ -z "$1" ]; then
    echo "KO!!! Error: Docker Hub username required"
    echo "Usage: ./build-and-push-multiarch.sh <your-dockerhub-username>"
    exit 1
fi

DOCKERHUB_USER=$1
IMAGE_NAME="iot-app"
PLATFORMS="linux/amd64,linux/arm64"

echo "Logging in to Docker Hub..."
docker login --username $DOCKERHUB_USER

echo ""
echo "Setting up multi-platform builder..."
# Create buildx builder if it doesn't exist
if ! docker buildx inspect multiarch &> /dev/null; then
    echo "Creating new builder 'multiarch'..."
    docker buildx create --name multiarch --use
else
    echo "Using existing builder 'multiarch'..."
    docker buildx use multiarch
fi

# Bootstrap the builder
docker buildx inspect --bootstrap

echo ""
echo "Building and pushing v1 for multiple platforms..."
echo "  Platforms: $PLATFORMS"
cp app-v1.py app.py
docker buildx build \
    --platform $PLATFORMS \
    -t $DOCKERHUB_USER/$IMAGE_NAME:v1 \
    --push \
    .

echo ""
echo "Building and pushing v2 for multiple platforms..."
echo "   Platforms: $PLATFORMS"
cp app-v2.py app.py
docker buildx build \
    --platform $PLATFORMS \
    -t $DOCKERHUB_USER/$IMAGE_NAME:v2 \
    --push \
    .

# echo ""
# echo "Restoring app.py to v1..."
# cp app-v1.py app.py

echo ""
echo "Done! Your multi-platform images are available at:"
echo "   - $DOCKERHUB_USER/$IMAGE_NAME:v1"
echo "   - $DOCKERHUB_USER/$IMAGE_NAME:v2"
echo ""
echo "These images support:"
echo "   - linux/amd64 (Ubuntu, Intel/AMD servers)"
echo "   - linux/arm64 (Mac M1/M2/M3, ARM servers)"
echo ""
echo "Next: Update deployment.yaml to use your image:"
echo "   image: $DOCKERHUB_USER/$IMAGE_NAME:v1"
echo ""
echo "Tip: To verify platforms, run:"
echo "   docker manifest inspect $DOCKERHUB_USER/$IMAGE_NAME:v1"
