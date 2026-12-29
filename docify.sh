#!/usr/bin/env bash
# Converts the Typst notes in src/ to PDF, in the pdf/ folder used by index.html.
# Run it from anywhere: ./build.sh

set -u

# source file : PDF name linked in index.html
NOTES=(
  "src/cv/computer_vision_and_cognitive_systems.typ:computer-vision.pdf"
  "src/ml/machine_learning.typ:machine-learning.pdf"
  "src/ai/artificial_intelligence.typ:artificial-intelligence.pdf"
  "src/emoi/economics_and_management_of_innovation.typ:emoi.pdf"
)

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FONTS="$ROOT/fonts/Google_Sans/static"
OUT="$ROOT/pdf"

if ! command -v typst >/dev/null 2>&1; then
  echo "Error: typst is not installed (https://github.com/typst/typst)" >&2
  exit 1
fi

mkdir -p "$OUT"
errors=0

for note in "${NOTES[@]}"; do
  src="${note%%:*}"
  pdf="${note##*:}"

  if [ ! -f "$ROOT/$src" ]; then
    echo "MISSING  $src" >&2
    errors=$((errors + 1))
    continue
  fi

  # Compile to a temporary file, so an error does not delete the old PDF
  tmp="$OUT/.tmp-$pdf"
  if typst compile --root "$ROOT" --font-path "$FONTS" "$ROOT/$src" "$tmp"; then
    mv -f "$tmp" "$OUT/$pdf"
    echo "OK       $src -> pdf/$pdf"
  else
    rm -f "$tmp"
    echo "FAILED   $src" >&2
    errors=$((errors + 1))
  fi
done

if [ "$errors" -gt 0 ]; then
  echo "Done with $errors problem(s)." >&2
  exit 1
fi
echo "Done."