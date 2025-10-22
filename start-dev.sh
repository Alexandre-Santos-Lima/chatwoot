#!/bin/bash
#
# Script para iniciar o ambiente de desenvolvimento do Chatwoot
#

# Garante que o script pare se houver um erro
set -e

echo "Iniciando serviços (PostgreSQL e Redis)..."
sudo service postgresql start
sudo service redis-server start

echo "Carregando ambiente Node.js (NVM)..."
# É crucial carregar o nvm e o rbenv no script
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use --lts

echo "Iniciando o servidor de desenvolvimento (pnpm dev)..."
pnpm dev