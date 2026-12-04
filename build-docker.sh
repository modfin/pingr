#!/bin/bash

NAME=pingrd
IMAGE_NAME=modfin/${NAME}

REVISION=$(git rev-parse HEAD)$(git diff --quiet HEAD || echo -dirty)
docker build \
    --label "org.opencontainers.image.revision=${REVISION}" \
    --label "org.opencontainers.image.source=https://github.com/modfin/pingr" \
    --label "se.modularfinance.image.path=." \
    -f ./Dockerfile.build -t ${IMAGE_NAME}:latest -t ${IMAGE_NAME}:0.0.1 .

docker push modfin/${NAME}:latest
docker push modfin/${NAME}:0.0.1

echo -- start by --
echo docker run -i -p 8080:8080 ${IMAGE_NAME}
