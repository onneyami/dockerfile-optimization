#!/bin/bash
set -e
echo "Building v1..."
docker build -f Dockerfile.v1 -t app:v1 .
echo "Building v2..."
docker build -f Dockerfile.v2 -t app:v2 .
echo "Building v3..."
docker build -f Dockerfile.v3 -t app:v3 .