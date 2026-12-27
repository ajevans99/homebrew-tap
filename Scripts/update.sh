#!/bin/bash
# Points each cask at its app's latest GitHub release, and prints the names of the ones it changed.
# Drafts and prereleases don't count. usage: Scripts/update.sh [cask…]
set -euo pipefail
cd "$(dirname "$0")/.."

casks=(Casks/*.rb)
if [[ $# -gt 0 ]]
then
  casks=()
  for name; do casks+=("Casks/${name}.rb"); done
fi

for cask in "${casks[@]}"
do
  url=$(sed -nE 's/^  url "([^"]+)"$/\1/p' "${cask}")
  current=$(sed -nE 's/^  version "([^"]+)"$/\1/p' "${cask}")
  repo=$(sed -nE 's#^https://github.com/([^/]+/[^/]+)/releases/download/.*#\1#p' <<<"${url}")
  if [[ -z "${repo}" ]] || [[ -z "${current}" ]]
  then
    echo "::error file=${cask}::Can't read its version, or its URL isn't a GitHub release." >&2
    exit 1
  fi

  latest=$(gh api "repos/${repo}/releases/latest" --jq .tag_name)
  latest=${latest#v}
  [[ "${latest}" != "${current}" ]] || continue
  newest=$(printf '%s\n%s\n' "${current}" "${latest}" | sort -V | tail -1)
  if [[ "${newest}" != "${latest}" ]]
  then
    echo "::warning file=${cask}::${repo}'s latest release is ${latest}, older than ${current}. Leaving it alone." >&2
    continue
  fi

  # The files can be a few minutes behind the release. The next run picks it up.
  file=$(mktemp)
  if ! curl -fsSL --retry 3 -o "${file}" "${url//"#{version}"/${latest}}"
  then
    echo "::warning file=${cask}::${repo} ${latest} doesn't have the file yet." >&2
    continue
  fi
  sha=$(shasum -a 256 "${file}" | cut -d ' ' -f 1)
  rm -f "${file}"

  sed -i.old -E "s/^  version \"[^\"]+\"$/  version \"${latest}\"/; s/^  sha256 \"[^\"]+\"$/  sha256 \"${sha}\"/" "${cask}"
  rm -f "${cask}.old"
  basename "${cask}" .rb
done
