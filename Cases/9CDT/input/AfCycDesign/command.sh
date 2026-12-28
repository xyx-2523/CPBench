#!/usr/bin/env bash
set -euo pipefail
: "${AFCYC_SCRIPT:?Set AFCYC_SCRIPT to afcyc_predict.py}"
: "${AF_PARAMS_DIR:?Set AF_PARAMS_DIR to the ColabDesign parameters}"
CASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${CASE_DIR}/../../output/AfCycDesign"
mkdir -p "${OUT_DIR}"
AFCYC_TARGET_CHAIN=A python "${AFCYC_SCRIPT}" smoke \
  "${CASE_DIR}/9CDT_AfCycDesign_input.pdb" \
  "$(sed -n '2p' "${CASE_DIR}/9CDT_AfCycDesign_input.fasta")" \
  "${OUT_DIR}"
