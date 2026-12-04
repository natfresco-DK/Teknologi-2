#!/usr/bin/env bash
set -e
docker build -t minside .
docker run -d --name site -p 8080:80 minside
curl --retry 10 --retry-all-errors --retry-delay 1 -f localhost:8080
docker stop site
docker rm site
docker run -d --name site2 -p 9090:80 minside
curl --retry 10 --retry-all-errors --retry-delay 1 -f localhost:9090
docker stop site2
docker rm site2