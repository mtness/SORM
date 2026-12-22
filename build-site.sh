#!/bin/bash
# Build script for SORM MkDocs site
# This script syncs root metadata files to docs/ and builds the site

set -e  # Exit on error

cd /home/mft/github/SORM

echo "📦 Syncing metadata files from root to docs/..."

# Copy metadata files that should be in both root and docs/
cp CONTRIBUTING.md docs/CONTRIBUTING.md
cp SECURITY.md docs/SECURITY.md
cp CHANGELOG.md docs/CHANGELOG.md
cp ROADMAP.md docs/ROADMAP.md
cp CODE_OF_CONDUCT.md docs/CODE_OF_CONDUCT.md
cp LICENSE docs/LICENSE.md

echo "✓ Metadata files synced"

echo "🔨 Building MkDocs site..."
source /home/mft/gh-venv/bin/activate
mkdocs build --strict --site-dir=site

echo "✓ Build complete!"
echo ""
echo "To preview locally, run:"
echo "  source ~/gh-venv/bin/activate"
echo "  mkdocs serve"
echo ""
echo "Or use the serve script:"
echo "  ./serve-site.sh"
