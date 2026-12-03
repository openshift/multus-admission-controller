#!/usr/bin/env bash
set -e

DEST_DIR="bin"

if [ ! -d ${DEST_DIR} ]; then
        mkdir ${DEST_DIR}
fi

# build with go modules
[ -n "$GO111MODULE" ] && echo "Warning: ignoring GO111MODULE=${GO111MODULE}: building with modules enabled"
unset GO111MODULE

echo "Building admission controller"
go build -o ${DEST_DIR}/webhook -ldflags "${LDFLAGS}" "$@" ./cmd/webhook
# go install ./...
