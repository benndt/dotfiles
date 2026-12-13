#!/usr/bin/env bash

PACKAGE_VERSION_FILE="$DOTFILES_CONFIG/.installed.yaml"
CONFIG_FILE="$DOTFILES_CONFIG/config.yaml"

RESET_COLOR='\033[0m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
LINK_START='\e]8;;'
LINK_END='\e]8;;\e\\'
LINK_NAME='\e\\'

_print_info() {
  local text=$1

  echo -e "\n${CYAN}${text}${RESET_COLOR}"
}

_print_link() {
  local text=$1
  local link=$2

  echo -e "${PURPLE}${LINK_START}${link}${LINK_NAME}${text}${LINK_END}${RESET_COLOR}"
}

_config_value() {
  yq -o=j -I=0 "$1" "$CONFIG_FILE"
}

_config_list() {
  yq "$1" "$CONFIG_FILE"
}

_get_latest_version() {
  local name="$1"
  local type="$2"

  if [ "$type" = "commit" ]; then
    curl -s "https://api.github.com/repos/$name/commits" | grep '"sha":' | head -n 1 | sed -E 's/.*"([^"]+)".*/\1/'
    return
  fi

  if [ "$type" = "release" ]; then
    curl -s "https://api.github.com/repos/$name/releases/latest" | grep '"tag_name":' | sed -E 's/.*"v?([^"]+)".*/\1/'
    return
  fi

  echo null
}

_get_current_version() {
  local name="$1"
  local command="$2"

  if [ "$command" != "" ]; then
    "$command" -V | sed -n 's/.*'"$(basename "$name")"' \([0-9.]*\).*/\1/p'
    return
  fi

  yq ".$name" < "$PACKAGE_VERSION_FILE"
}

_update_current_version() {
  local name="$1"
  local version="$2"

  yq -i ".$name = \"${version}\"" "$PACKAGE_VERSION_FILE"
}

_update_pacman_packages() {
  _print_info "Update all pacman packages"
  sudo pacman -Syu
}

_update_yay_packages() {
  _print_info "Update yay packages"
  yay -Syu
}

_update_pipx_packages() {
  _print_info "Update pipx packages"
  pipx upgrade-all
}

_update_nvim_dependencies() {
  _print_info "Update nvim dependencies"
  nvim --headless "+Lazy! sync" +qa
  nvim --headless "+MasonUpdate" +qa
  echo ""
  nvim --headless "+TSUpdate" +qa
  echo ""
}

_update_self_managed() {
  local name update_cmd

  _config_value ".packages.self_managed[]" | while read -r dependency; do
    name=$(echo "$dependency" | yq ".name")
    update_cmd=$(echo "$dependency" | yq ".update_cmd")

    _print_info "Update $name"
    eval "$update_cmd"
  done
}

_update_git_file_downloads() {
  local name type cmd latest_version current_version

  _config_value ".packages.git_file_downloads[]" | while read -r dependency; do
    name=$(echo "$dependency" | yq ".name")
    type=$(echo "$dependency" | yq ".type")
    cmd=$(echo "$dependency" | yq ".cmd")

    _print_info "Update $name"
    latest_version=$(_get_latest_version "$name" "$type")
    current_version=$(_get_current_version "$name")

    if [ "$current_version" = "$latest_version" ]; then
      echo "Already up to date."
      continue
    fi

    temp_dir=$(mktemp -d)
    eval "$cmd"
    rm -rf "$temp_dir"
    _update_current_version "$name" "$latest_version"
  done
}

_update_git_repositories() {
  local name git_path post_cmd changes

  _config_value ".packages.git_repositories[]" | while read -r dependency; do
    name=$(echo "$dependency" | yq ".name")
    git_path=$(echo "$dependency" | yq ".path")
    post_cmd=$(echo "$dependency" | yq ".post_cmd")

    _print_info "Update $name"
    changes=$(git -C "$(eval realpath "$git_path")" pull)

    echo "$changes"

    if [ "$changes" = "Already up to date." ] || [ "$post_cmd" = null ]; then
      continue
    fi

    eval "$post_cmd"
  done
}

_print_manual_downloads() {
  local name link
  _print_info "Manual Downloads"

  _config_value ".packages.manual_downloads[]" | while read -r dependency; do
    name=$(echo "$dependency" | yq ".name")
    link=$(echo "$dependency" | yq ".link")

    _print_link "$name" "$link"
  done
}
