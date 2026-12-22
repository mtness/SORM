#!/bin/bash
# ONE command to refresh the local site after editing source .md files.
#   ./build-site.sh
# Mirrors root markdown into docs/, then builds the MkDocs site into site/.

set -euo pipefail
cd "$(dirname "$0")"

./sync-to-docs.sh

echo "🔨 Building MkDocs site..."
source /home/mft/gh-venv/bin/activate
mkdocs build --strict --site-dir=site

echo "✓ Build complete. Preview with: ./serve-site.sh"
