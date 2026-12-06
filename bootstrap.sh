#!/usr/bin/env bash
set -euo pipefail

REPO_URL="https://github.com/RaitP1/devbox-ansible.git"
DEST="${DEST:-$HOME/dev/devbox-ansible}"

sudo apt-get update
sudo apt-get install -y ansible git make

if [ ! -d "$DEST/.git" ]; then
  mkdir -p "$(dirname "$DEST")"
  git clone "$REPO_URL" "$DEST"
fi

cd "$DEST"
make deps
make run </dev/tty
