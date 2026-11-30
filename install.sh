#!/usr/bin/env bash
set -euo pipefail

read -r -p "Continue? (Y/N): " choice
case "$choice" in
  [Yy])
    echo "Continuing installation..."
    ;;
  [Nn])
    echo "Exiting."
    exit 0
    ;;
  *)
    echo "Invalid input. Please enter Y or N." >&2
    exit 1
    ;;
esac

apt update && apt install -y python3-venv python3-full
python3 -m venv venv
# shellcheck disable=SC1091
source venv/bin/activate
pip install requests

python3 bot.py
