#!/usr/bin/env bash
# shellcheck disable=SC1091
set -eu

########## ########## ########## ########## ########## ##########
# load constants
set +u
if [[ -z $ROOT_DIR ]]; then
    dotfiles_dir="$(cd "$(dirname "$0")"; pwd)"
    declare -r dotfiles_dir
    source "$dotfiles_dir/00_constants.sh"
fi
set -u
########## ########## ########## ########## ########## ##########

logger -p info 'コマンドラインツールをインストールします...'
count_down 3
brew install --formula cloc jq tealdeer tree ripgrep
brew install --formula fnm go shellcheck swiftlint swiftformat
brew install --formula tailscale

logger -p info 'GUIをインストールします...'
count_down 3
brew install --cask affinity sf-symbols
brew install --cask hex-fiend zed
brew install --cask google-chrome orbstack
brew install --cask itsycal keka maccy loop shottr
brew install --cask rex-app font-meslo-lg-nerd-font

logger -p info '次のGUIアプリはApp Storeからインストールしてください'
color_print -n tip 'Xcode, Developer, TestFlight'
color_print -n tip 'Pixelmator, Logoist, Tunacan2'
