#!/usr/bin/env bash
set -e
docker volume create data
docker run --rm -v data:/data alpine sh -c "echo hej > /data/besked.txt"
docker run --rm -v data:/data alpine cat /data/besked.txt
docker run --rm -v data:/data alpine sh -c "echo hej igen > /data/besked.txt"
docker run --rm alpine sh -c '! [ -f /data/besked.txt ] && echo;'
docker run -d --name volume-write -v data:/data minside
docker exec volume-write sh -c "echo minBesked > /data/minBesked.txt"
docker rm -f volume-write
docker run --rm -v data:/data minside cat /data/minBesked.txt