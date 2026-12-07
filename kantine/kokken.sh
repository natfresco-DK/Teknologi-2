#!/usr/bin/env bash
set -e
docker run -d --name kok -p 8080:80 nginx