#!/bin/bash

set -e

CRT_UID=$(id -u)
CRT_GID=$(id -g)

docker compose -f docker/compose.yaml build --build-arg UID=$CRT_UID --build-arg GID=$CRT_GID
