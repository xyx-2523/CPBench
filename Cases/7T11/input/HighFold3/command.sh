#!/usr/bin/env bash
set -euo pipefail
: "${HF3_ROOT:?Set HF3_ROOT to the HighFold3 runtime}"
: "${AF3_MODEL_DIR:?Set AF3_MODEL_DIR to the AlphaFold3 parameters}"
CASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${CASE_DIR}/../../output/HighFold3"
mkdir -p "${OUT_DIR}"
read -r -a EXTRA_ARGS < "${CASE_DIR}/7T11_HF3_args.txt"
python "${HF3_ROOT}/run_alphafold.py" \
  --json_path="${CASE_DIR}/7T11_HF3_input.json" \
  --model_dir="${AF3_MODEL_DIR}" \
  --output_dir="${OUT_DIR}" \
  --run_data_pipeline=false \
  --run_inference=true \
  --num_recycles=10 \
  --num_diffusion_samples=5 \
  --flash_attention_implementation=cudnn \
  "${EXTRA_ARGS[@]}"
