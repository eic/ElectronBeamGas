#!/bin/bash
# Generate one electron beam-gas sample with GETaLM inside a pinned eic_xl image.
#   ./generate.sh <energy: 5|9|10|18> [events, default: as in the steering file]
# Environment:
#   IMAGE       container image (default: eic_xl 26.12.0-stable on CVMFS)
#   GETALM_REV  GETaLM revision (default: 0929a0c)
#   OUT         output directory (default: ./out/<energy>GeV)
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
E=${1:?beam energy: 5, 9, 10 or 18}
NEV=${2:-}
IMAGE=${IMAGE:-/cvmfs/singularity.opensciencegrid.org/eicweb/eic_xl:26.12.0-stable}
REV=${GETALM_REV:-0929a0c}
NAME=GETaLM1.0.0-2.0_ElectronBeamGas_${E}GeV_emin10keV
OUT=${OUT:-$HERE/out/${E}GeV}
SRC=$HERE/.getalm/$REV

if [ ! -d "$SRC" ]; then
  mkdir -p "$HERE/.getalm"
  git clone -q https://github.com/adamjaro/GETaLM.git "$SRC"
  git -C "$SRC" checkout -q "$REV"
fi

mkdir -p "$OUT"
cp "$HERE"/steerFiles/*.txt "$HERE"/steerFiles/*.xlsx "$OUT"/
cp "$HERE/steerFiles/$NAME.ini" "$OUT/$NAME.ini"
[ -n "$NEV" ] && sed -i -E "s/^nev *=.*/nev = ${NEV}/" "$OUT/$NAME.ini"
{
  echo "image=$IMAGE"
  echo "getalm=$(git -C "$SRC" rev-parse HEAD)"
  echo "steering=$NAME.ini"
} > "$OUT/provenance.txt"

cd "$OUT"
apptainer exec -B "$HERE" -B "$OUT" "$IMAGE" bash -c \
  "echo root=\$(root-config --version) >> provenance.txt; python3 $SRC/GETaLM $NAME.ini" > "$NAME.log" 2>&1
ls -l "$OUT"
