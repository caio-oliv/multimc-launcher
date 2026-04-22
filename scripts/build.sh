#!/usr/bin/env bash

set -e;

DOCKERFILE="build.dockerfile";
OUTPUT_PATH="output";

rm -rf $OUTPUT_PATH;

podman build --file $DOCKERFILE --tag multi-mc-launcher --target export --output $OUTPUT_PATH .;
