# Changelog

All significant changes to the ΨORM repository are documented here.

## [14.1] - December 2026
- **The Browsable Static Site Edition.** 

### Added
- **Static Site Infrastructure:** Complete MkDocs website with Sumi theme, deployed via GitHub Pages
- **Custom Branding:** SORM logo integration, golden accent color (#D9A64A), dark blue backgrounds (#252b38)
- **Landing Page:** Hero section with feature grids highlighting Entry Points and Evidence & Formalization
- **Navigation Improvements:** 
  - Reorganized sidebar: Core Thesis → Basics → Bridges → Master Index → Evidence & Insights → Notes → Musings → Neologisms → Glossary → Project
  - Simplified section labels (removed "section-" and "Musing" prefixes)
  - Collapsible navigation (only active section expanded)
  - Project section with License, Contributing, Code of Conduct, Security, Changelog, Roadmap, and Publishing Guide
- **Publishing Guide:** Comprehensive documentation for building, testing, and deploying the site (`docs/PUBLISHING.md`)
- **Build Automation:** 
  - `build-site.sh` script for local builds with automatic metadata file syncing
  - GitHub Actions workflow for automated deployment
  - Automatic syncing of root metadata files to `docs/` directory
- **Bridge Enhancements:** Added "What to Read Next" links in Christian, Buddhism, Islam, and Hinduism bridges
- **Styling:** 
  - Centered dedication statements with serif font and subtle backgrounds
  - Custom footer: "built with gratitude for mm by mtness and the machines"
  - Dark mode support with SORM color scheme
- **Logo Assets:** Added `logo/sorm-patch.webp` and `logo/sorm-patch-v2.webp`

### Changed
- **Notes Formatting:** Fixed consistency in metadata display (Date, Status, Related Concepts) across all field notes
- **Requirements:** Updated to include `mkdocs-ng` and `mkdocs-sumi` dependencies
- **GitHub Pages Configuration:** Configured to deploy from GitHub Actions instead of branch
- **Project Section:** Reordered to place License first

### Technical Details
- Site URL: https://mtness.github.io/SORM/
- Theme: Sumi (MkDocs NG)
- Automated deployment via GitHub Actions on push to `feature/static-site`
- Metadata files (CONTRIBUTING.md, SECURITY.md, etc.) automatically synced from root to `docs/` during build

## [14.0] - October 2026

### Added
- **The Lexicon & Architecture Edition.** 
- Added `/neologisms/` folder: A complete precision vocabulary (18 terms) built from Greek and Latin roots to replace overloaded standard terminology. Includes *Archetopos*, *Frequenbasin*, *Ektoplax*, *Toponarch*, *Symnoet*, and the anomaly terms.
- Added `/basics/` folder: A five-part introductory curriculum using simple metaphors (The Home and the Garden, The Vehicle and the Driver) to make the framework accessible to absolute beginners.
- Added `/notes/` folder: The raw quarry. A chronological repository for field notes, DC transmissions, and origin stories (e.g., "On the Origin of SORM").
- Added `/musings/` folder: A repository for non-canonical explorations and speculative extensions (Musings 01 through 09).
- Expanded the `/bridges/` directory to include 22 distinct worldviews and traditions.

### Changed
- Updated `README.md` to reflect the new repository architecture and provide clear reading paths for different types of readers.
- Updated `MASTER-INDEX.md` to include "Part VII: Supplementary Architecture."

# Release Notes — v14.0 (The Bridge Expansion)

**Date:** September 18, 2026
**Author:** Robert Vannrox

This release marks a major expansion of the SORM repository. The framework's ontology and mechanics are unchanged. What has changed is the accessibility of the framework to new readers.

## What's New

### Bridges: Expanded from 9 to 22

Thirteen new bridges have been added, covering:

- **Philosophical traditions:** Stoicism, Existentialism-Absurdism, Secular Humanism
- **Religious traditions:** Judaism, Sikhism, Jainism, Baha'i, Confucianism, Shinto
- **Esoteric traditions:** Thelema-Crowley, Golden Dawn, Witchcraft-Wicca
- **Scientific traditions:** Psychedelic Science

Each bridge presents ΨORM in the language and concepts of its audience. They are invitations, not replacements.

### New Section: XXXIII — The Experience of Consciousness at Death

A standalone synthesis of the ΨORM account of death as an eight-stage basin transition: decoupling, reversion, migration, arrival, integration, restoration, planning, and re-projection.

### Revisions to Existing Sections

- **Section VIII:** Added VIII.2.10 (Why Swales Are Necessary)
- **Section IX:** Added IX.3.1 (Swales at Death) and IX.3.2 (Reunification with Reserve Energy)
- **Section X:** Revised for the 4 Hz benchmark and state-dependent cycling
- **Section XVIII:** Added XVIII.3.1 (Pharmacological Reduction of Filtering)

### Repository Hygiene

- Removed the redundant `Bridges to Mainstream.md`
- Consolidated all bridge content into `bridges-overview.md`
- Updated README and MASTER-INDEX to version 13.7 / 14.0
- Expanded routing tables in README and MASTER-INDEX

## What Has Not Changed

- The four foundational claims
- The ontological hierarchy (quanta, garbons, swales, soul, consciousness vector)
- The mathematical formalization
- The falsifiability posture



## [13.0] — 2026-08-21

### Added
- All 26 sections converted to modular Markdown format
- `MASTER-INDEX.md` with working links to all sections
- `glossary.md`, `predictions.md`, `ah-hah.md` as reference materials
- `CONTRIBUTING.md` with AI policy statement
- `ROADMAP.md` for future development
- `CODE_OF_CONDUCT.md` and `SECURITY.md`

### Changed
- Repository structure moved from PDF to Markdown
- `README` renamed to `README.md`
- Default branch changed to `develop`
- `main` branch protected with pull request requirement

### Removed
- All obsolete PDFs (replaced by Markdown files)
- `release-notes-v12.0.md` (replaced by v13.0 release on GitHub)

### Fixed
- All links in MASTER-INDEX.md verified and corrected

## [12.0] — 2026-08-19

- Initial seed document published
- DOI assigned: `10.5281/zenodo.22036494`
