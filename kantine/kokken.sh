#!/usr/bin/env bash
set -e
docker run -d --name kok -p 8080:80 nginx
docker exec kok sh -c "ls /etc/nginx/conf.d"
docker kok logs kok