#!/bin/bash
# Installs casks the way people do, checks what arrives, and uninstalls them. Run it on a machine you
# can throw away: it replaces the apps' own copies in /Applications. usage: Scripts/check.sh <cask>…
set -euo pipefail

tap=${TAP:-ajevans99/tap}
for name
do
  echo "::group::${name}"
  # Installing by the full name is what tells Homebrew to trust it.
  brew install --cask "${tap}/${name}"
  brew audit --cask --strict "${tap}/${name}"
  version=$(brew info --cask --json=v2 "${tap}/${name}" | jq -r '.casks[0].version')
  brew info --cask --json=v2 "${tap}/${name}" | jq -r '.casks[0].artifacts[].app? // empty | .[0]' | while read -r app
  do
    # Gatekeeper's own answer: signed, notarized, and unchanged.
    spctl --assess --type execute --verbose=2 "/Applications/${app}"
    codesign --verify --deep --strict "/Applications/${app}"
    built=$(plutil -extract CFBundleShortVersionString raw "/Applications/${app}/Contents/Info.plist")
    [[ "${built}" == "${version}" ]] || {
      echo "::error::${app} says it's ${built}, not ${version}."; exit 1
    }
  done
  brew uninstall --cask --zap "${tap}/${name}"
  echo "${name} ${version} installs, opens past Gatekeeper, and uninstalls."
  echo "::endgroup::"
done
