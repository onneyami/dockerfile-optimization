#!/bin/bash
echo "Image sizes:"
docker images app:v1 --format "{{.Size}}" | xargs -I {} echo "v1: {}"
docker images app:v2 --format "{{.Size}}" | xargs -I {} echo "v2: {}"
docker images app:v3 --format "{{.Size}}" | xargs -I {} echo "v3: {}"