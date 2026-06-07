#!/bin/bash

TARGET="$1"
ARCH="$2"

if [ -z "$TARGET" ] || [ -z "$ARCH" ]; then
    echo "Usage: $0 <targetuser@ip> <arch>"
    echo "e.g. ./copyToTarget.sh qnxuser@192.168.1.2 aarch64"
    exit 1
fi

if [ "$ARCH" = "aarch64" ]; then
    SOURCE_DIR="nto-aarch64-le"
else
    SOURCE_DIR="nto-x86_64-o"
fi

ssh "$TARGET" 'mkdir -p /data/home/qnxuser/lib /data/home/qnxuser/bin' || exit 1

scp ${SOURCE_DIR}/build/libyaml-cpp.so $TARGET:/data/home/qnxuser/lib
scp ${SOURCE_DIR}/build/libyaml-cpp.so.0.9 $TARGET:/data/home/qnxuser/lib
scp ${SOURCE_DIR}/build/libyaml-cpp.so.0.9.0  $TARGET:/data/home/qnxuser/lib
scp ${SOURCE_DIR}/build/lib/* $TARGET:/data/home/qnxuser/lib

scp ${SOURCE_DIR}/build/test/yaml-cpp-tests $TARGET:/data/home/qnxuser/bin
scp ${SOURCE_DIR}/build/util/parse $TARGET:/data/home/qnxuser/bin
scp ${SOURCE_DIR}/build/util/read $TARGET:/data/home/qnxuser/bin
scp ${SOURCE_DIR}/build/util/sandbox $TARGET:/data/home/qnxuser/bin