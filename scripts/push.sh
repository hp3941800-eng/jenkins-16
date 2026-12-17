#!/bin/sh
set -e
docker push "$IMAGE_NAME:$BUILD_NUMBER" 
docker push "$IMAGE_NAME:latest"