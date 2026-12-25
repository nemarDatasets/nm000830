#!/usr/bin/env bash
# Re-run the BIDS conversion (converter commit ca02b73ce3) from a local download of the source release:
# https://plos.figshare.com/articles/dataset/Frequency-resolved_analysis_of_coherent_oscillations_of_local_cerebral_blood_volume_measured_with_near-infrared_spectroscopy_and_systemic_arterial_pressure_in_healthy_human_subjects/7708514
# usage: bash code/conversion/run.sh <dataset root> <downloaded release dir> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The source files are not shipped in this repository.
set -euo pipefail
ROOT=$(cd "$1" && pwd); SRC=$(cd "$2" && pwd); OUT=$3; WORK=${4:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id figshare_collection_4398278 --source "$SRC" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/figshare_collection_4398278.json" --commit ca02b73ce3
