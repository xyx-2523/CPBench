#!/usr/bin/env bash
set -euo pipefail
: "${BOLTZ_BIN:=boltz}"
: "${BOLTZ_CACHE_DIR:?Set BOLTZ_CACHE_DIR to the task-local cache containing ccd.pkl}"
: "${BOLTZ_CHECKPOINT:?Set BOLTZ_CHECKPOINT to boltz1_conf.ckpt}"
CASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${CASE_DIR}/../../output/CyclicBoltz1"
mkdir -p "${OUT_DIR}"
"${BOLTZ_BIN}" predict "${CASE_DIR}/input.yaml" \
  --out_dir "${OUT_DIR}" \
  --cache "${BOLTZ_CACHE_DIR}" \
  --checkpoint "${BOLTZ_CHECKPOINT}" \
  --accelerator gpu --devices 1 --num_workers 2 --output_format pdb \
  --diffusion_samples 1 --recycling_steps 3 --sampling_steps 50
