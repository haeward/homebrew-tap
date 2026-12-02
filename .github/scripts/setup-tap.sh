#!/usr/bin/env bash
set -euo pipefail

# Use the checked-out event revision, including the merge commit on pull requests.
brew update
tap_path=$(brew --repository haeward/tap)
mkdir -p "$(dirname "$tap_path")"
ln -sfn "$GITHUB_WORKSPACE" "$tap_path"
brew trust --tap haeward/tap
