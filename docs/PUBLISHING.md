# Publishing the SORM Static Site

This guide explains how to build, test, and deploy the ΨORM static site.

## Prerequisites

- Python 3.8+
- Git
- GitHub account with push access to the repository

## Local Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/mtness/SORM.git
   cd SORM
   ```

2. **Create a virtual environment:**
   ```bash
   python3 -m venv ~/gh-venv
   source ~/gh-venv/bin/activate
   ```

3. **Install dependencies:**
   ```bash
   pip install mkdocs-ng mkdocs-sumi pymdown-extensions mkdocs-redirects
   ```

## Building the Site

### Option 1: Use the Build Script (Recommended)

The build script automatically syncs metadata files and builds the site:

```bash
./build-site.sh
```

This script:
- Copies metadata files (CONTRIBUTING.md, SECURITY.md, CHANGELOG.md, ROADMAP.md, CODE_OF_CONDUCT.md, LICENSE) from root to `docs/`
- Builds the MkDocs site with strict mode
- Prepares the site for preview or deployment

### Option 2: Manual Build

If you prefer to build manually:

```bash
# Sync metadata files
cp CONTRIBUTING.md docs/CONTRIBUTING.md
cp SECURITY.md docs/SECURITY.md
cp CHANGELOG.md docs/CHANGELOG.md
cp ROADMAP.md docs/ROADMAP.md
cp CODE_OF_CONDUCT.md docs/CODE_OF_CONDUCT.md
cp LICENSE docs/LICENSE.md

# Build the site
source ~/gh-venv/bin/activate
mkdocs build --strict --site-dir=site
```

## Previewing the Site

To preview the site locally:

```bash
source ~/gh-venv/bin/activate
mkdocs serve
```

Visit `http://127.0.0.1:8000/SORM/` in your browser.

## Why Metadata Files Need Syncing

The site uses files from two locations:

1. **Root directory** (`/`) - Original files for GitHub
   - CONTRIBUTING.md
   - SECURITY.md
   - CHANGELOG.md
   - ROADMAP.md
   - CODE_OF_CONDUCT.md
   - LICENSE

2. **Docs directory** (`docs/`) - Used by MkDocs for the site
   - Same files, but MkDocs reads from here

**The build script (and GitHub Actions) automatically sync these files** so you only need to edit the root versions.

## Deployment

### Automatic Deployment (Recommended)

GitHub Actions automatically builds and deploys the site when you push to `feature/static-site`:

1. **Make your changes** (edit files, commit, push):
   ```bash
   git add .
   git commit -m "Update documentation"
   git push origin feature/static-site
   ```

2. **GitHub Actions will:**
   - Install dependencies
   - Sync metadata files from root to `docs/`
   - Build the site
   - Deploy to GitHub Pages

3. **Wait 2-3 minutes**, then visit:
   ```
   https://mtness.github.io/SORM/
   ```

### Manual Deployment

If you need to deploy manually:

```bash
# Build the site
./build-site.sh

# The site is now in the site/ directory
# You can deploy it using any static hosting service
```

## GitHub Pages Configuration

**Important:** GitHub Pages must be configured to use GitHub Actions as the deployment source:

1. Go to repository **Settings** → **Pages**
2. Under "Build and deployment" → "Source"
3. Select **"GitHub Actions"** (not "Deploy from a branch")
4. Save

This allows the workflow to deploy the site automatically.

## Troubleshooting

### Site shows 404 after deployment

**Cause:** GitHub Pages is not configured to use GitHub Actions

**Fix:**
1. Go to Settings → Pages
2. Change source to "GitHub Actions"
3. Push a new commit to trigger deployment

### Changes don't appear locally

**Cause:** You edited root files but didn't sync them to `docs/`

**Fix:**
```bash
./build-site.sh
```

Or manually copy the files:
```bash
cp CONTRIBUTING.md docs/CONTRIBUTING.md
# ... repeat for other files
mkdocs build --strict
```

### Build fails with "Unrecognised theme name: 'sumi'"

**Cause:** Dependencies not installed

**Fix:**
```bash
source ~/gh-venv/bin/activate
pip install mkdocs-ng mkdocs-sumi pymdown-extensions mkdocs-redirects
```

### Build fails with missing files

**Cause:** Navigation references files that don't exist

**Fix:** Check `mkdocs.yml` and ensure all referenced files exist in `docs/`

## File Structure

```
SORM/
├── CONTRIBUTING.md          # Root version (edit this)
├── SECURITY.md              # Root version (edit this)
├── CHANGELOG.md             # Root version (edit this)
├── ROADMAP.md               # Root version (edit this)
├── CODE_OF_CONDUCT.md       # Root version (edit this)
├── LICENSE                  # Root version (edit this)
├── build-site.sh            # Build script
├── mkdocs.yml               # MkDocs configuration
├── docs/                    # MkDocs source directory
│   ├── CONTRIBUTING.md      # Synced from root
│   ├── SECURITY.md          # Synced from root
│   ├── ...                  # Other synced files
│   ├── assets/              # CSS, JS, images
│   ├── sections/            # Main content
│   ├── bridges/             # Bridge documents
│   └── ...
└── site/                    # Generated site (don't edit)
```

## Why `docs/` is Necessary

1. It Contains All Your Site Content
2. MkDocs Configuration Points to It
3. Keeps Root Directory Clean


## Quick Reference

| Task | Command |
|------|---------|
| Build site locally | `./build-site.sh` |
| Preview site | `mkdocs serve` |
| Deploy | `git push origin feature/static-site` |
| Check build | `mkdocs build --strict` |

## Notes

- The `site/` directory is generated and should not be committed
- Always use `--strict` flag to catch warnings during build
- Test your changes locally before pushing
- The build script is the easiest way to build locally
- GitHub Actions handles everything automatically on push

## Additional Resources

- [MkDocs Documentation](https://www.mkdocs.org/)
- [Sumi Theme Documentation](https://github.com/ffMathy/sumi)
- [GitHub Pages Documentation](https://docs.github.com/en/pages)

---

*Built with gratitude by mtness and the machines*