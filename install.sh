#!/usr/bin/env bash
set -euo pipefail

echo "==> Instalando AI coding agents..."

if ! command -v npm >/dev/null 2>&1; then
  echo "Erro: npm não encontrado. Instale Node.js/npm antes de executar este script." >&2
  exit 1
fi

install_npm_pkg() {
  local pkg="$1"
  if npm list -g --depth=0 "$pkg" >/dev/null 2>&1; then
    echo "==> $pkg já está instalado globalmente."
  else
    echo "==> Instalando $pkg..."
    npm install -g "$pkg"
  fi
}

install_npm_pkg "@anthropic-ai/claude-code"
install_npm_pkg "@openai/codex"

if command -v agy >/dev/null 2>&1; then
  echo "==> agy já está instalado."
else
  echo "==> Instalando Antigravity CLI (agy)..."
  curl -fsSL https://antigravity.google/cli/install.sh | bash
fi

mkdir -p "$HOME/.local/bin"
PATH_LINE='export PATH="$HOME/.local/bin:$PATH"'
for rc_file in "$HOME/.bashrc" "$HOME/.zshrc"; do
  if [ -e "$rc_file" ] && ! grep -qxF "$PATH_LINE" "$rc_file" 2>/dev/null; then
    echo "$PATH_LINE" >> "$rc_file"
  fi
done

echo "==> Pronto. Reinicie o terminal ou execute: source ~/.bashrc"
