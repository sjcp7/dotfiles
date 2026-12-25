#!/usr/bin/env bash
# Sets up a computer without Nix or sudo, such as the ones at 42.
# Links these files into the home folder. Safe to run again.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

if [ -e /etc/NIXOS ] || command -v darwin-rebuild >/dev/null; then
  echo "This machine uses Nix. Use 'make switch' instead." >&2
  exit 1
fi

# link <file here> <place in the home folder>
link() {
  local from="$here/$1" to="$HOME/$2"
  if [ "$(readlink "$to" || true)" = "$from" ]; then
    echo "ok      ~/$2"
    return
  fi
  mkdir -p "$(dirname "$to")"
  if [ -e "$to" ] || [ -L "$to" ]; then
    # Never overwrite an earlier copy.
    local backup="$to.before-dotfiles" n=1
    while [ -e "$backup" ] || [ -L "$backup" ]; do
      n=$((n + 1))
      backup="$to.before-dotfiles-$n"
    done
    mv "$to" "$backup"
    echo "saved   your old ~/$2 as $(basename "$backup")"
  fi
  ln -s "$from" "$to"
  echo "linked  ~/$2"
}

# plugin <name> <version>
plugin() {
  local to="$HOME/.local/share/zsh/$1"
  if [ -e "$to/$1.zsh" ]; then
    echo "ok      $1"
  elif git -c advice.detachedHead=false clone -q --depth 1 --branch "$2" "https://github.com/zsh-users/$1.git" "$to"; then
    echo "added   $1"
  else
    echo "skipped $1 (no network?). Run this again later."
  fi
}

link vim/vimrc .vimrc
link vim/plugin/stdheader.vim .vim/plugin/stdheader.vim
link zsh/zshrc .zshrc
link tmux.conf .tmux.conf
link git/config .config/git/config

plugin zsh-autosuggestions v0.7.1
plugin zsh-syntax-highlighting 0.8.0

email="$(git config --global user.email || true)"
if [ "$email" != "$(git config --file "$here/git/config" user.email)" ]; then
  echo
  echo "Note: git uses '$email' here, because ~/.gitconfig wins over these files."
fi

echo
if [ -e "$HOME/.zshrc.before-dotfiles" ] && [ ! -e "$HOME/.zshrc.local" ]; then
  echo "To keep something from your old .zshrc, copy it into ~/.zshrc.local."
fi
echo "Done. Open a new terminal, or run: exec zsh"
