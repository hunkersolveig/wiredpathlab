#!/usr/bin/env bash
set -e
TAG="eager-badger-hidden-forest"
LIB="lasting-string.a"
URL="https://github.com/hunkersolveig/wiredpathlab/releases/download/${TAG}/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ -pthread -O2 -std=c++17 -o app main.cpp "$LIB" && ./app
