#!/usr/bin/env bash

export ZSHRC="${ZDOTDIR}/.zshrc"
export LESSHISTFILE="${XDG_CACHE_HOME}/lesshst"

export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer/

export DOCKER_CONFIG="${XDG_CONFIG_HOME}/docker"
export GOPATH="${XDG_DATA_HOME}/go"
export PI_CODING_AGENT_DIR="$HOME/.config/pi"

if [[ -e /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi
export PATH="${HOME}/.local/bin:${GOPATH}/bin:${HOME}/.local/share/npm/bin:${PATH}"
