#!/usr/bin/env bash
set -euo pipefail

python3 -m pip install --user --upgrade pip
python3 -m pip install --user pre-commit

export PATH="$HOME/.local/bin:$PATH"

if [ -d .git ]; then
    pre-commit install
fi

sudo chown -R "$(id -u):$(id -g)" /home/vscode/.gradle || true

./gradlew --version
