#!/bin/sh
set -e
echo "$DOCKERHUB_PSW" | docker login -u "$DOCKERHUB_USR" --password-stdin