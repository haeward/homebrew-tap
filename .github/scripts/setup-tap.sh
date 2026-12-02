#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  if [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  else
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
  fi

  if [[ -n "${GITHUB_PATH:-}" ]]; then
    printf '%s\n%s\n' "$(brew --prefix)/bin" "$(brew --prefix)/sbin" >>"$GITHUB_PATH"
  fi
  if [[ -n "${GITHUB_ENV:-}" ]]; then
    printf 'HOMEBREW_PREFIX=%s\nHOMEBREW_CELLAR=%s\nHOMEBREW_REPOSITORY=%s\n' \
      "$(brew --prefix)" "$(brew --cellar)" "$(brew --repository)" >>"$GITHUB_ENV"
  fi
fi

# Use the checked-out event revision, including the merge commit on pull requests.
brew update
tap_path=$(brew --repository haeward/tap)
mkdir -p "$(dirname "$tap_path")"
ln -sfn "$GITHUB_WORKSPACE" "$tap_path"
brew trust --tap haeward/tap
