#!/usr/bin/env bash
set -euo pipefail
: "${HF1_ROOT:?Set HF1_ROOT to the HighFold checkout}"
: "${COLABFOLD_BIN:=colabfold_batch}"
CASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${CASE_DIR}/../../output/HighFold1"
mkdir -p "${OUT_DIR}"
read -r -a EXTRA_ARGS < "${CASE_DIR}/8DA0_HF1_args.txt"
(cd "${HF1_ROOT}" && "${COLABFOLD_BIN}" "${EXTRA_ARGS[@]}" "${CASE_DIR}/8DA0_HF1_input.fasta" "${OUT_DIR}")
