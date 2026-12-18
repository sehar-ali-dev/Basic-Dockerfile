# Basic Dockerfile — Hello Captain

A lightweight Docker project built on `alpine:latest` as part of the roadmap.sh DevOps track. The container prints `"Hello, Captain!"` by default and supports custom names at both build time (`ARG`) and runtime (`ENV`).

## Project Structure
- `Dockerfile` — Minimal Alpine image with `ARG`/`ENV` name configuration
- `compose.yaml` — Docker Compose setup for streamlined builds
- `README.md` — Project overview and usage instructions

## Usage

### 1. Default Build & Run (`Hello, Captain!`)
    docker build -t hello-captain .
    docker run --rm hello-captain

### 2. Build With Custom Name (`ARG`)
    docker build --build-arg NAME=Sehar -t hello-captain:adv .
    docker run --rm hello-captain:adv

### 3. Runtime Override (`ENV`, no rebuild required)
    docker run --rm -e TARGET_NAME=DevOps hello-captain:adv

### 4. Using Docker Compose
    NAME=Sehar docker compose up --build

## Tech Stack
- Docker Engine (`docker-ce`) on Ubuntu (WSL 2)
- Alpine Linux (`alpine:latest`)
- Docker Compose
https://roadmap.sh/projects/basic-dockerfile