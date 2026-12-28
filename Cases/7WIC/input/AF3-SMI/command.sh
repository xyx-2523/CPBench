#!/usr/bin/env bash
set -euo pipefail
: "${AF3_ROOT:?Set AF3_ROOT to the AlphaFold3 checkout}"
: "${AF3_MODEL_DIR:?Set AF3_MODEL_DIR to the AlphaFold3 parameters}"
: "${AF3_DB_DIR:?Set AF3_DB_DIR to the sequence databases}"
CASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${CASE_DIR}/../../output/AF3-SMI"
mkdir -p "${OUT_DIR}"
python "${AF3_ROOT}/run_alphafold.py" \
  --json_path="${CASE_DIR}/af3_smi_input.json" \
  --model_dir="${AF3_MODEL_DIR}" \
  --db_dir="${AF3_DB_DIR}" \
  --output_dir="${OUT_DIR}" \
  --run_data_pipeline=true \
  --run_inference=true \
  --num_recycles=10 \
  --num_diffusion_samples=1 \
  --flash_attention_implementation=cudnn
