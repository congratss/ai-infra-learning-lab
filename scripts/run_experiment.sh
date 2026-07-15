#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONFIG_PATH="${1:-}"
VENV_DIR="${VENV_DIR:-${ROOT_DIR}/.venv}"
PYTHON_BIN="${VENV_DIR}/bin/python"

if [[ -z "${CONFIG_PATH}" ]]; then
  echo "usage: bash scripts/run_experiment.sh <config.yaml>" >&2
  exit 2
fi

if [[ "${CONFIG_PATH}" != /* ]]; then
  CONFIG_PATH="${ROOT_DIR}/${CONFIG_PATH}"
fi

if [[ ! -f "${CONFIG_PATH}" ]]; then
  echo "error: config does not exist: ${CONFIG_PATH}" >&2
  exit 2
fi

if [[ ! -x "${PYTHON_BIN}" ]]; then
  echo "error: virtual environment is missing; run scripts/setup_env.sh first" >&2
  exit 2
fi

RUN_ID="$(date -u +'%Y%m%dT%H%M%SZ')"
OUTPUT_DIR="${ROOT_DIR}/outputs/${RUN_ID}"
mkdir -p "${OUTPUT_DIR}"

cp "${CONFIG_PATH}" "${OUTPUT_DIR}/config.yaml"
printf '%q ' "${PYTHON_BIN}" "${ROOT_DIR}/src/example_experiment.py" --config "${CONFIG_PATH}" \
  >"${OUTPUT_DIR}/command.txt"
printf '\n' >>"${OUTPUT_DIR}/command.txt"

{
  echo "timestamp_utc=${RUN_ID}"
  echo "working_directory=${ROOT_DIR}"
  echo "python=$(${PYTHON_BIN} --version 2>&1)"
  echo "pip=$(${PYTHON_BIN} -m pip --version 2>&1)"
  echo "git=$(git --version 2>&1 || true)"
  echo "git_commit=$(git -C "${ROOT_DIR}" rev-parse HEAD 2>/dev/null || echo unavailable)"
  echo "kernel=$(uname -a 2>&1 || true)"
  if command -v nvidia-smi >/dev/null 2>&1; then
    echo "nvidia_smi_begin"
    nvidia-smi
    echo "nvidia_smi_end"
  else
    echo "nvidia_smi=unavailable"
  fi
} >"${OUTPUT_DIR}/environment.txt"

set +e
"${PYTHON_BIN}" "${ROOT_DIR}/src/example_experiment.py" --config "${CONFIG_PATH}" \
  2>&1 | tee "${OUTPUT_DIR}/run.log"
STATUS="${PIPESTATUS[0]}"
set -e

echo "${STATUS}" >"${OUTPUT_DIR}/exit_code.txt"
echo "Artifacts saved to: ${OUTPUT_DIR}"
exit "${STATUS}"
