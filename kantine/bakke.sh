#!/usr/bin/env bash
set -e
docker volume create bakke
docker run --rm -v bakke:/bakke alpine sh -c "echo mad > /bakke/mad.txt"
docker run --rm -v bakke:/bakke alpine cat /bakke/mad.txt
docker run --rm alpine sh -c '! [ -f /bakke/mad.txt ] && echo;'