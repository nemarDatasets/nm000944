#!/usr/bin/env bash
# Re-run the BIDS conversion of osf_75fet from the OSF release, https://osf.io/75fet (converter commit 7487420284).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Download the release first and set SOURCE to its directory; the original files are not part of this dataset.
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at the downloaded release instead of the campaign path
# ("<PATH_TO_DATA>"). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
SOURCE=$(cd "${SOURCE:?set SOURCE to the downloaded OSF release}" && pwd)
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id osf_75fet --source "$SOURCE" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/osf_75fet.json" --commit 7487420284
