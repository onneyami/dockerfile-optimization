# Dockerfile Optimization: from 800MB to 2MB

This project demonstrates Dockerfile optimization techniques using a simple Go application. It showcases three stages:

1. **v1** – naive Dockerfile with full `golang` image (~800 MB)
2. **v2** – multi-stage build with `alpine` runtime (~9 MB)
3. **v3** – static binary on `scratch` (~2 MB)

Each version is committed separately to show the evolution.

## Technologies

- Docker
- Go
- Git

## Building and Comparing

```bash
./scripts/build.sh
./scripts/compare-sizes.sh
```

Expected output: 

```
v1: 850MB
v2: 9.2MB
v3: 1.8MB
```

## Explanation of Techniques

### v1 - Naive

Uses full `golang` image (includes compiler, toolchain, OS)

Copies entire source, builds inside final image

Includes unnecessary build tools and OS components

### v2 - Multi-stage + Alpine

**Builder stage** : compiles the binary using **`golang:alpine` (smaller than full** `golang`)

**Runtime stage** : copies only the binary into `alpine` (≈5MB base)

Removes all build dependencies from final image

### v3 - Static Binary on Scratch

Disables CGO (`CGO_ENABLED=0`) to produce a static binary

Strips debug symbols (`-ldflags="-s -w"`)

Uses `scratch` (empty image) as final base

Resulting image is just the binary – minimal and secure
