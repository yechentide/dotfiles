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

function divider() {
    echo
    print_divider | color_print -n tip
}

divider
color_print -n tip '[CLI - インストール] '
color_print -n info 'シェル・基本ツール: wget   gnu-sed   coreutils   moreutils   dateutils   gnutls'
color_print -n info '検索・システム管理: fastfetch   smartmontools   htop   tmux'
color_print -n info 'メディア・ネットワーク: ffmpeg   imagemagick   nmap   arp-scan'
color_print -n info '開発・ビルド: cmake   goose   sqlc   luajit   uv'
color_print -n info 'AI・開発ツール: ollama   swiftdraw   asc'

divider
color_print -n tip '[CLI - 更新]'
color_print -n info 'zsh   git   rsync'

divider
color_print -n tip '[GUI - インストール]'
color_print -n info '開発・ターミナル: iterm2   visual-studio-code   coteditor   sublime-text'
color_print -n info 'API・DB・開発: rapidapi   hoppscotch   rockxy   tableplus   temurin'
color_print -n info 'デザイン・3D: magicavoxel   blender   godot   figma'
color_print -n info '画像・動画・録画: snipaste   obs   cap   balenaetcher   mediahuman-audio-converter'
color_print -n info 'システム・操作: rectangle   mac-mouse-fix   stats   keycastr   betterdisplay   macs-fan-control   karabiner-elements   mos'
color_print -n info 'コミュニケーション・情報: steam   iina   obsidian'

divider
color_print -n tip '[App Store - インストール]'
color_print -n info '画面収録・動画: GIPHY_CAPTURE   DaVinci_Resolve_Studio   MotionScape'
