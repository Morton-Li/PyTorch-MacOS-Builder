#!/usr/bin/env bash
set -euo pipefail

# Intel runners no longer get Homebrew bottles for this dependency chain.
# Pin the upstream universal macOS binary; do not modify runner Python links.
readonly version=4.14.4
readonly sha256=de1429cbcd37d761c5b01153aa99f6f7df7b9a6796d0bd6661bea72782954c72
readonly release="ccache-${version}-darwin"
install_dir="$(mktemp -d "${RUNNER_TEMP:?}/ccache.XXXXXX")"
readonly install_dir
readonly archive="${install_dir}/${release}.tar.gz"

curl --fail --silent --show-error --location --retry 3 --connect-timeout 15 \
    --max-time 120 --output "$archive" \
    "https://github.com/ccache/ccache/releases/download/v${version}/${release}.tar.gz"
printf '%s  %s\n' "$sha256" "$archive" | shasum -a 256 -c -
tar -xzf "$archive" -C "$install_dir" "${release}/ccache"
"${install_dir}/${release}/ccache" --version
printf '%s\n' "${install_dir}/${release}" >> "${GITHUB_PATH:?}"
