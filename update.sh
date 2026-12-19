#!/bin/bash
set -e

echo "Ensuring nvm and node versions are handled..."
if [ -s "$HOME/.nvm/nvm.sh" ]; then
    export NVM_DIR="$HOME/.nvm"
    \. "$NVM_DIR/nvm.sh"

    if [ -f .nvmrc ]; then
        nvm install
        nvm use
    fi
fi

echo "Updating project dependencies..."
npx npm-check-updates -u
npm install
if npm approve-scripts --help >/dev/null 2>&1; then
    npm approve-scripts --all || true
fi
npm audit fix || true
npm run lint
npm run build

echo "Update complete."
