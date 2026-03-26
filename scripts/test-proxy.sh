#!/bin/bash
set -e

echo "=== Testing Docker Registry Proxy ==="

# 1. Clean local images
echo "Cleaning local images..."
docker rmi alpine:latest || true

# 2. Install alpine image (should be cached)
echo "Pulling alpine:latest through proxy..."
time docker pull alpine:latest

echo -e "\n=== First pull completed. Now checking cache ==="

# 3. Delete local image
echo "Removing local alpine image..."
docker rmi alpine:latest

# 4. Download again (should be cached)
echo "Pulling alpine:latest again (should be cached)..."
time docker pull alpine:latest

echo -e "\n=== Test complete ==="
echo "Check Nexus logs to confirm caching:"
echo "docker logs nexus | grep 'alpine'"