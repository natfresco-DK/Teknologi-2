#!/usr/bin/env bash
set -e
docker run -d --name kok -p 8080:80 nginx
docker exec kok sh -c "ls /etc/nginx/conf.d"
docker logs kok
docker run -d --name kok2 -p 9090:80 nginx
docker stop kok kok2
docker rm kok kok2