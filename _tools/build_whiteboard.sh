#!/usr/bin/env bash
# Builds the whiteboard example from the remoc repository and places it below
# examples/whiteboard, where the page /examples/whiteboard.html loads it from.
#
#     _tools/build_whiteboard.sh [path/to/remoc/checkout]
#
# Re-run it whenever the example changes.
set -euo pipefail

site="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
remoc="$(cd -- "${1:-"${site}/../remoc"}" && pwd)"
out="$(mktemp -d)"
trap 'rm -rf -- "${out}"' EXIT

"${remoc}/examples/whiteboard/build.sh" "${out}"

# The site brings its own page.
mkdir -p -- "${site}/examples/whiteboard"
cp -- "${out}"/whiteboard.{js,css} "${out}"/whiteboard_wasm.js "${out}"/whiteboard_wasm_bg.wasm \
    "${site}/examples/whiteboard/"
