#!/bin/bash
# Serve script for SORM MkDocs site
# This script activates the virtual environment and starts the development server

set -e  # Exit on error

cd /home/mft/github/SORM

echo "🚀 Starting MkDocs development server..."
echo ""

source /home/mft/gh-venv/bin/activate
mkdocs serve
