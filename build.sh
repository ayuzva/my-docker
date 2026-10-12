#!/bin/bash

# Record calling directory
CALLING_DIR=$(pwd)

# Switch into the directory of this script
SCRIPT_DIR=$(dirname "$0")
cd $SCRIPT_DIR

# This script builds the docker image defined in Dockerfile.
DOCKER_BUILDKIT=1 docker build -t andy-cv:latest .

# Go back to the calling directory
cd $CALLING_DIR