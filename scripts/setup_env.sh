#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PYTHON_BIN="${PYTHON_BIN:-python3}"
VENV_DIR="${VENV_DIR:-${ROOT_DIR}/.venv}"
LOCK_FILE="${ROOT_DIR}/requirements.lock.txt"

if ! command -v "${PYTHON_BIN}" >/dev/null 2>&1; then
  echo "error: ${PYTHON_BIN} was not found in PATH" >&2
  exit 1
fi

if [[ ! -f "${LOCK_FILE}" ]]; then
  echo "error: dependency lock file does not exist: ${LOCK_FILE}" >&2
  exit 1
fi

if [[ ! -d "${VENV_DIR}" ]]; then
  echo "Creating virtual environment: ${VENV_DIR}"
  "${PYTHON_BIN}" -m venv "${VENV_DIR}"
else
  echo "Reusing virtual environment: ${VENV_DIR}"
fi

VENV_PYTHON="${VENV_DIR}/bin/python"

if [[ ! -x "${VENV_PYTHON}" ]]; then
  echo "error: virtual environment Python is missing: ${VENV_PYTHON}" >&2
  exit 1
fi

"${VENV_PYTHON}" -m pip install --requirement "${LOCK_FILE}"
"${VENV_PYTHON}" -m pip check

echo
echo "Environment is ready."
"${VENV_PYTHON}" --version
"${VENV_PYTHON}" -m pip --version
echo "Activate it with: source .venv/bin/activate"
