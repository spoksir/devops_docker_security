#!/bin/sh
set -e

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh spoksir/express-app spoksir/testing"
  exit 1
fi
git clone "https://github.com/$1" repo
docker build -t "$2" repo

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin
docker push "$2"
