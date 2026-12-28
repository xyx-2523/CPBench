#!/usr/bin/env bash
set -euo pipefail
: "${HF2_ROOT:?Set HF2_ROOT to the HighFold2 checkout}"
CASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT="${CASE_DIR}/7Y24_HF2_input.a3m"
OUT_DIR="${CASE_DIR}/../../output/HighFold2"
mkdir -p "${OUT_DIR}"
(cd "${HF2_ROOT}" && python prediction.py --model-type alphafold2_multimer_v3 "${INPUT}" "${OUT_DIR}" --flag-cyclic-peptide 0 1 --index-ss 1 1 6 --unnatural_residue DPN DTR --amber --num-relax 1)
