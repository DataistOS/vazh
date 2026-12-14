# Changelog

## [0.1.1] - 2026-12-14

### Added
- Added the Archify architecture build pipeline (`docs/architecture/archify/archify-build.sh`) with Google-style English comments to validate and deliver architecture JSON views as HTML artifacts and generate `index.html`.
- Added five validated Archify architecture views for `vazh`: `01-context`, `02-structure`, `03-flows`, `04-states`, and `vazh`.

## [0.1.0] - 2026-12-08

### Added
- **Management App (`lib/`)**: Flutter workspace for loading locale assets, browsing and editing translation entries, viewing validation feedback, and managing read-only SDK access tokens.
- **Locale & Schema Assets (`assets/`)**: Initial `fa` and `en` locale definitions with `meta` and `entries` structure, placeholder `{param}` support, glossary terms (`assets/glossary/terms.json`), and entry schema (`assets/schemas/entry.schema.json`).
- **Token Bundles (`packages/tokens/`)**: Generated `manifest.json` and locale bundle files (`bundles/fa.bundle.json`, `bundles/en.bundle.json`).
- **Flutter Client SDK (`packages/vazh_flutter/`)**: Added `VazhClient` with fallback locale resolution and template formatting, `VazhProvider` for widget tree access, `TemplateFormatter`, and generated `VazhStrings` type-safe accessors (`lib/src/generated/vazh_strings.g.dart`).
- **Build & Code Generation (`scripts/build_vazh.py`)**: Added automated script to validate locale keys and `{param}` placeholders, generate token bundles, and output `vazh_strings.g.dart`.
- **Repository Standards**: Added `README.md`, Google-style `.gitignore`, `VERSION` (`0.1.0`), and release automation workflow.