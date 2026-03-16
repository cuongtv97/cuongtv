#!/bin/bash
#
docker stop web || true
docker rm web || true
#
docker build -t my-nginx .
docker run -d -p 80:80 --name web my-nginx
