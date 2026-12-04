#!/usr/bin/env bash
set -e
docker run -d --name web nginx:alpine
docker exec web ls /usr/share/nginx/html
docker logs cache
