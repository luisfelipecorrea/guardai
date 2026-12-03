#!/usr/bin/env bash
# Prepara o GuardAI no Ubuntu/WSL: dependências, Hermes, projeto e teste do laboratório.
# Uso (dentro do Ubuntu):
#   curl -fsSL https://raw.githubusercontent.com/luisfelipecorrea/guardai/main/scripts/setup-guardai.sh | bash
set -euo pipefail

REPO_URL="https://github.com/luisfelipecorrea/guardai.git"
DEST="${GUARDAI_DIR:-$HOME/guardai}"
SKIP_HERMES="${SKIP_HERMES:-0}"   # só para testes do script

passo() { printf '\n\033[1;36m==> %s\033[0m\n' "$1"; }

SUDO=""
if [ "$(id -u)" -ne 0 ]; then SUDO="sudo"; fi

passo "1/4 Instalando dependências (pode pedir a sua senha do Ubuntu)"
$SUDO apt-get update -y
$SUDO apt-get install -y git curl ca-certificates tar coreutils python3 build-essential libatomic1

passo "2/4 Instalando o Hermes"
export PATH="$HOME/.local/bin:$PATH"
if [ "$SKIP_HERMES" = "1" ]; then
    echo "SKIP_HERMES=1: pulando a instalação do Hermes."
elif command -v hermes >/dev/null 2>&1; then
    echo "Hermes já instalado: $(command -v hermes)"
else
    curl -fsSL https://hermes-agent.nousresearch.com/install.sh -o /tmp/hermes-install.sh
    bash /tmp/hermes-install.sh --skip-browser --skip-computer-use
    rm -f /tmp/hermes-install.sh
fi
if ! grep -q '.local/bin' "$HOME/.bashrc" 2>/dev/null; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
fi

passo "3/4 Baixando o projeto GuardAI em $DEST"
if [ -d "$DEST/.git" ]; then
    git -C "$DEST" pull --ff-only
else
    git clone "$REPO_URL" "$DEST"
fi

passo "4/4 Rodando o teste do laboratório (print 02-validacao.png)"
cd "$DEST/lab"
python3 test_login.py

cat <<EOF

$(printf '\033[1;32m')Tudo pronto!$(printf '\033[0m')

Próximos passos:
  1. Configure o modelo de IA (só na primeira vez):
       hermes setup
  2. Abra o agente NA PASTA do projeto:
       cd $DEST
       hermes
  3. Siga o roteiro de prints em docs/rodando-no-hermes.md

Se aparecer "hermes: command not found", feche e abra o Ubuntu de novo.
EOF
