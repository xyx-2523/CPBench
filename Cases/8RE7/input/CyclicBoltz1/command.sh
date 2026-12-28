#!/usr/bin/env bash
set -euo pipefail
: "${BOLTZ_BIN:=boltz}"
CASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${CASE_DIR}/../../output/CyclicBoltz1"
mkdir -p "${OUT_DIR}"
"${BOLTZ_BIN}" predict "${CASE_DIR}/input.yaml" \
  --out_dir "${OUT_DIR}" \
  --use_msa_server \
  --accelerator gpu --devices 1 --num_workers 0 --output_format pdb \
  --diffusion_samples 1 --recycling_steps 3 --sampling_steps 50
