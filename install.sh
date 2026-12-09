#!/bin/sh
set -eu
python -m venv .venv
. .venv/bin/activate
pip install -e .
echo installed loadout-palworld-2026
# tac4-c45f
