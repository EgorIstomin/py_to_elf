#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./build_elf.sh path/to/script.py
# Output:
#   ./dist/<name>  (ELF executable)

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 path/to/script.py"
  exit 2
fi

SRC="$1"
if [[ ! -f "$SRC" ]]; then
  echo "ERROR: file not found: $SRC"
  exit 2
fi

NAME="$(basename "$SRC" .py)"

# 1) Create isolated venv (local)
python3 -m venv .venv
# shellcheck disable=SC1091
source .venv/bin/activate

# 2) Install packer
python -m pip install --upgrade pip >/dev/null
python -m pip install pyinstaller >/dev/null

# 3) Build one-file ELF
pyinstaller --onefile --clean --noconfirm --name "$NAME" "$SRC" >/dev/null

echo
echo "Done."
echo "ELF binary: ./dist/$NAME"
file "./dist/$NAME" || true
