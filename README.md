# Docker Registry Proxy with Nexus

This project demonstrates how to set up a caching proxy for Docker images using Sonatype Nexus Repository Manager. The proxy caches images from Docker Hub, significantly speeding up subsequent pulls and reducing bandwidth usage.

## Purpose

- Reduce image pull times in CI/CD pipelines.
- Cache frequently used images locally.
- Provide a local Docker registry for internal images.
- Understand Docker registry proxying concepts.

## Technologies

- Docker / Docker Compose
- Sonatype Nexus Repository Manager 3
- Bash
- Git

## Setup Instructions

### 1. Start Nexus

```bash
./scripts/start-nexus.sh
```

Wait for Nexus to fully start (60 seconds). Access UI at **`http://localhost:8081`. Default credentials:** **`admin` /** `admin123` (first login requires password change).

### 2. Configure Nexus Proxy Repository

```
# Replace with actual admin password if changed
./scripts/configure-nexus.sh admin123
```

This creates a Docker proxy repository on port `8082` that caches images from Docker Hub.

### 3. Configure Docker Daemon

```
sudo ./scripts/configure-docker.sh
```

This adds `http://localhost:8082` as a registry mirror and marks it as insecure (for local testing).

### 4. Verify Configuration

```
docker info | grep -A 5 'Registry Mirrors'
```

Should show `http://localhost:8082`.

### 5. Test the Proxy

```
./scripts/test-proxy.sh
```

Expected output: first pull takes time (downloading from Docker Hub via proxy), second pull is significantly faster (from cache).

### 6. Clean Up

```
./scripts/cleanup.sh
```

## Manual Testing

You can also test manually:

```
# Clear local cache and images
docker system prune -af

# Pull an image (first time)
time docker pull alpine:latest

# Remove it
docker rmi alpine:latest

# Pull again (should be cached)
time docker pull alpine:latest
```

Check Nexus cache:

```
docker logs nexus | grep "alpine"
```
