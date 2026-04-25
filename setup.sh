#!/bin/bash

# Paperclip Setup Script for macOS/Linux
# This script initializes Paperclip with the state from this repository.

set -e

HOME_DIR=$(eval echo ~$USER)
PAPERCLIP_DIR="$HOME_DIR/.paperclip/instances/default"

echo "🚀 Starting Paperclip initialization..."

# 1. Install dependencies
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first."
    exit 1
fi

echo "📦 Installing paperclipai CLI..."
npm install -g paperclipai

# 2. Create directory structure
echo "📂 Creating Paperclip directory structure..."
mkdir -p "$PAPERCLIP_DIR/db"
mkdir -p "$PAPERCLIP_DIR/data/storage"
mkdir -p "$PAPERCLIP_DIR/data/backups"
mkdir -p "$PAPERCLIP_DIR/logs"
mkdir -p "$PAPERCLIP_DIR/secrets"
mkdir -p "$PAPERCLIP_DIR/workspaces"

# 3. Copy files
echo "📄 Copying configuration files..."
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

cp "$SCRIPT_DIR/config/.env" "$PAPERCLIP_DIR/.env"
cp "$SCRIPT_DIR/config/master.key" "$PAPERCLIP_DIR/secrets/master.key"
cp -r "$SCRIPT_DIR/workspaces/"* "$PAPERCLIP_DIR/workspaces/"
cp "$SCRIPT_DIR/data/latest.sql" "$PAPERCLIP_DIR/data/backups/latest.sql"

# 4. Patch config.json
echo "🛠️ Patching config.json..."
sed "s|{{HOME}}|$HOME_DIR|g" "$SCRIPT_DIR/config/config.json" > "$PAPERCLIP_DIR/config.json"

echo "✅ Initialization complete!"
echo ""
echo "To start Paperclip, run:"
echo "  paperclipai run"
echo ""
echo "To restore the database state, you can use the SQL file at:"
echo "  $PAPERCLIP_DIR/data/backups/latest.sql"
echo "(Paperclip usually handles state automatically if the 'db' folder is preserved, but since we are using a SQL dump, you might need to run a restore command or import it into the embedded postgres)."
