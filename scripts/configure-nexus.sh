#!/bin/bash
set -e

NEXUS_URL="http://localhost:8081"
NEXUS_USER="admin"
NEXUS_PASS="${1:-admin123}"

echo "Configuring Docker proxy repository..."

# 1. Get token for API
TOKEN=$(curl -s -u "$NEXUS_USER:$NEXUS_PASS" \
  -X POST "$NEXUS_URL/service/rest/v1/security/sessions" \
  -H "Content-Type: application/json" \
  -d '{"userId":"admin","password":"'$NEXUS_PASS'"}' | jq -r '.token')

if [ "$TOKEN" == "null" ] || [ -z "$TOKEN" ]; then
  echo "Authentication failed. Please check credentials."
  exit 1
fi

# 2. Create Docker proxy repository
curl -X POST "$NEXUS_URL/service/rest/v1/repositories/docker/proxy" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "docker-hub-proxy",
    "online": true,
    "storage": {
      "blobStoreName": "default",
      "strictContentTypeValidation": true
    },
    "cleanup": {
      "policyNames": ["weekly-cleanup"]
    },
    "proxy": {
      "remoteUrl": "https://registry-1.docker.io",
      "contentMaxAge": 1440,
      "metadataMaxAge": 1440
    },
    "docker": {
      "v1Enabled": false,
      "forceBasicAuth": true,
      "httpPort": 8082
    },
    "dockerProxy": {
      "indexType": "HUB"
    }
  }'

echo "Docker proxy repository created on port 8082"