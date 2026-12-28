#!/usr/bin/env bash
set -euo pipefail

CABSdock \
  -i 9GRM_CABSdock_input.receptor.pdb \
  -p PSICHVHRPDWPCAYR \
  --ca-rest-file 9GRM_CABSdock_input.ca_restraints.txt \
  --ca-rest-weight 1.0 \
  -r 10 -a 20 -y 50 -s 50 -n 10000 -k 10 -o M -v 3 \
  -w "${RUN_DIR:-cabsdock_run_20261207_restart1}"
