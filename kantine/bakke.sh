#!/usr/bin/env bash
set -e
docker volume create bakke
docker run --rm -v bakke:/bakke alpine sh -c "echo mad > /bakke/mad.txt"
docker run --rm -v bakke:/bakke alpine cat /bakke/mad.txt
docker run --rm alpine sh -c '! [ -f /bakke/mad.txt ] && echo;'
docker volume create bestillinger
docker build -t bestilling .
docker run -d --name bakke -v bestillinger:/bestillinger bestilling
docker exec bakke sh -c "echo mad > /bestillinger/bestilling.txt"
docker stop bakke
docker rm bakke
docker run --rm -v bestillinger:/bestillinger bestilling cat /bestillinger/bestilling.txt