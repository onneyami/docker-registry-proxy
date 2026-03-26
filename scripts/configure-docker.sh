#!/bin/bash
set -e

echo "Configuring Docker daemon to use proxy..."

# Create and update daemon.json
sudo mkdir -p /etc/docker
sudo cp docker/daemon.json /etc/docker/daemon.json

echo "Restarting Docker daemon..."
sudo systemctl restart docker

echo "Docker configured. Verify with: docker info | grep -A 5 'Registry Mirrors'"