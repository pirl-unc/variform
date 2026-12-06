#!/bin/bash
set -euo pipefail

PYTHON="${PYTHON:-python3}"
PYTHON_EXE="$("${PYTHON}" -c 'import sys; print(sys.executable)')"

"${PYTHON_EXE}" -m ruff check variform/ tests/
echo "Passes ruff check"

"${PYTHON_EXE}" -m ty check --error-on-warning --python "${PYTHON_EXE}" variform
echo "Passes ty check"
