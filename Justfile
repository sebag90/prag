CONTAINER_NAME := "prag-guide"
PORT := "8080"

default:
    @just --list

# Start local guide server in Podman
up:
    podman run -d --rm --name {{CONTAINER_NAME}} -p {{PORT}}:8080 -v ./:/srv:ro,z docker.io/library/python:3.13-alpine python3 -m http.server 8080 -d /srv
    @echo "Serving on http://0.0.0.0:{{PORT}}"

# Stop local guide server
down:
    -podman stop {{CONTAINER_NAME}}
