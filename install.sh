#!/bin/bash

set -e

dnf install python3 python3-pip git wget hostname -y
python3 -m pip install pipx
pipx ensurepath
pipx --version
pipx install ansible-core
