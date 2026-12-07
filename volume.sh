#!/usr/bin/env bash
set -e
docker volume create data
docker run --rm -v data:/data alpine sh -c "echo hej > /data/besked.txt"
docker run --rm -v data:/data alpine cat /data/besked.txt
docker run --rm -v data:/data alpine sh -c "echo hej igen > /data/besked.txt"
docker run --rm alpine sh -c '! [ -f /data/besked.txt ] && echo;'
docker run -v data:/data alpine sh -c "echo hej 2 > /data/ny_besked.txt"
docker rm data
docker run --rm -v data:/data alpine cat /data/ny_besked.txt