#!/bin/bash
# Simple startup script for Azure VM or VM Scale Set
# This installs Docker, pulls your image, and runs your container.

# Update system and install Docker
sudo apt-get update -y
sudo apt-get install -y docker.io

# Start and enable Docker
sudo systemctl start docker
sudo systemctl enable docker

# Pull your Docker image from Docker Hub
sudo docker pull cassandracrawford/uber-app

# Run the container, exposing port 5000
sudo docker run -d -p 5000:5000 cassandracrawford/uber-app
