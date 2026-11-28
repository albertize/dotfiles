#!/usr/bin/env bash

# Create symbolic links regardless of the directory from which this script runs.
set -u

repo_dir=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || exit 1

link_file() {
  local relative_source=$1
  local destination=$2
  local source="$repo_dir/$relative_source"
  local answer

  if [[ ! -e $source ]]; then
    printf 'Source not found: %s\n' "$source" >&2
    return 1
  fi

  if [[ -e $destination && $destination -ef $source ]]; then
    printf 'Already linked: %s\n' "$destination"
    return 0
  fi

  if [[ -e $destination || -L $destination ]]; then
    printf '"%s" already exists. Replace it? [y/N] ' "$destination"
    read -r answer
    case $answer in
      y|Y) rm -rf -- "$destination" || return 1 ;;
      *) printf 'Skipped: %s\n' "$destination"; return 0 ;;
    esac
  fi

  mkdir -p -- "$(dirname -- "$destination")" || return 1
  ln -s -- "$source" "$destination" || return 1
  printf 'Created: %s -> %s\n' "$destination" "$source"
}

vimrc="${XDG_CONFIG_HOME:-$HOME/.config}/vim/vimrc"

link_file "vim/vimrc" "$vimrc" || exit 1
if [[ ! $vimrc -ef "$repo_dir/vim/vimrc" ]]; then
  exit 0
fi

for legacy_vimrc in "$HOME/.vimrc" "$HOME/.vim/vimrc"; do
  if [[ $legacy_vimrc -ef $vimrc && -L $legacy_vimrc ]]; then
    if [[ ${legacy_vimrc##*/} == vimrc && ${legacy_vimrc%/*} -ef ${vimrc%/*} ]]; then
      continue
    fi
    unlink -- "$legacy_vimrc" || exit 1
    printf 'Removed old link: %s\n' "$legacy_vimrc"
  elif [[ -f $legacy_vimrc ]]; then
    printf 'Vim checks "%s" before "%s". Move the former aside to activate this configuration.\n' \
      "$legacy_vimrc" "$vimrc" >&2
  fi
done
