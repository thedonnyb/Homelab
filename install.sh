#!/bin/bash

set -e

dnf install python3 python3-pip git wget hostname -y

python3 -m pip install pipx
echo "$HOME/.local/bin" >> $GITHUB_PATH
pipx --version
pipx install ansible-core
