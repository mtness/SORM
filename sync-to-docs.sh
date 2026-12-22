#!/bin/bash
# Sync source markdown from repo root into docs/ (the MkDocs docs_dir).
# Root is the single source of truth; docs/ is a generated mirror.
#
# Preserved (docs-only, never overwritten):
#   docs/README.md   - landing page (root README.md is the GitHub readme)
#   docs/PUBLISHING.md, docs/LICENSE.md
#
# Not synced:
#   Early PDFs/      - binary PDFs, not site content
#   feature_request.md - GitHub issue template, not site content

set -euo pipefail
cd "$(dirname "$0")"

# Mirror content directories root -> docs/
for d in basics bridges musings neologisms notes sections; do
  rsync -a --delete "$d/" "docs/$d/"
done

# Root-level markdown -> docs/ (keep the landing page and issue template out)
for f in *.md; do
  case "$f" in
    README.md|feature_request.md) continue ;;
  esac
  cp -a "$f" "docs/$f"
done

# License is not markdown at root
cp LICENSE docs/LICENSE.md

echo "✓ Source markdown synced to docs/"
