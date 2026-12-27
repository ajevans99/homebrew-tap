#!/bin/bash
# Prints, as JSON, the machine to test each cask on. Apps for macOS 27 need the only hosted machine
# that has it. usage: Scripts/matrix.sh [cask…]
set -euo pipefail
cd "$(dirname "$0")/.."

for name
do
  runner=macos-26
  if grep -q 'macos: :golden_gate' "Casks/${name}.rb"; then runner=xcode-27; fi
  jq -n --arg cask "${name}" --arg runner "${runner}" '{cask: $cask, runner: $runner}'
done | jq -sc .
