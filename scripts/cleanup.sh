#!/bin/bash
echo "Stopping Nexus..."
cd nexus
docker-compose down -v

echo "Removing Docker proxy configuration..."
sudo rm -f /etc/docker/daemon.json
sudo systemctl restart docker

echo "Cleanup complete"