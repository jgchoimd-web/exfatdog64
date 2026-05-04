#!/usr/bin/env bash
set -euo pipefail

# exfatbog64 convenience setup for Fatdog64
# - installs gcc + vim
# - adds common CLI quality-of-life aliases and tools

if [[ ${EUID:-$(id -u)} -ne 0 ]]; then
  echo "Run as root: sudo $0" >&2
  exit 1
fi

if ! command -v gslapt >/dev/null 2>&1; then
  echo "gslapt command not found. Enable package manager first." >&2
  exit 1
fi

echo "[1/3] Updating package database..."
gslapt --update

echo "[2/3] Installing developer/editor packages..."
# gcc + vim and a few practical utilities
# shellcheck disable=SC2086
gslapt --install gcc make vim git curl wget htop ripgrep

echo "[3/3] Applying convenience profile..."
mkdir -p /etc/profile.d
cat > /etc/profile.d/exfatbog64.sh <<'PROFILE'
# exfatbog64 defaults
alias ll='ls -alF --color=auto'
alias la='ls -A --color=auto'
alias l='ls -CF --color=auto'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'

export EDITOR=vim
export VISUAL=vim
export PAGER=less

# Better prompt (user@host:path)
if [[ -n "${PS1:-}" ]]; then
  PS1='[\u@\h \W]\\$ '
fi
PROFILE

echo "Done. Re-login or run: source /etc/profile.d/exfatbog64.sh"
