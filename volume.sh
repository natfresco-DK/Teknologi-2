#!/usr/bin/env bash
set -e
docker volume create data
docker run --rm -v data:/data alpine sh -c "echo hej > /data/besked.txt"
docker run --rm -v data:/data alpine cat /data/besked.txt
docker run --rm -v data:/data alpine sh -c "echo hej igen > /data/besked.txt"
docker run --rm alpine sh -c '! [ -f /data/besked.txt ] && echo;'
docker run --rm -v data:/minside alpine sh -c "echo hej igen > /minside/besked.txt"
docker run --rm -v data:/minside alpine cat /minside/besked.txt