#!/usr/bin/env bash
set -e
docker build -t dagensret .
docker run -d --name ret -p 8080:80 dagensret
curl --retry 10 --retry-all-errors --retry-delay 1 -f localhost:8080
docker stop ret
docker rm ret