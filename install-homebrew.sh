#!/usr/bin/env bash
set -euo pipefail

BREW_VERSION="5.1.6"
BREW_TARBALL="https://github.com/Homebrew/brew/archive/refs/tags/${BREW_VERSION}.tar.gz"

if [[ "$(uname -s)" == "Linux" ]]; then
    BREW_PREFIX="/home/linuxbrew/.linuxbrew"
else
    BREW_PREFIX="/opt/homebrew"
fi

echo "Installing Homebrew ${BREW_VERSION} to ${BREW_PREFIX}"

sudo mkdir -p "${BREW_PREFIX}"
sudo chown -R "$(id -un):$(id -gn)" "${BREW_PREFIX}"

curl -fsSL "${BREW_TARBALL}" | tar -xz -C "${BREW_PREFIX}" --strip-components=1

eval "$(${BREW_PREFIX}/bin/brew shellenv)"

brew --version
echo "Homebrew ${BREW_VERSION} installed successfully."
