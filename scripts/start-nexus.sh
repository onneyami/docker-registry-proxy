#!/bin/bash
set -e

echo "Starting Nexus..."
cd nexus
docker-compose up -d

echo "Waiting for Nexus to start (60 seconds)..."
sleep 60

echo "Nexus is running at http://localhost:8081"
echo "Default credentials: admin / admin123 (first login will require password change)"