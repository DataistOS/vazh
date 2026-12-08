# Vazh

Centralized localization and text management system with a Flutter management app, locale JSON assets, generated token bundles, and a Flutter client SDK (`vazh_flutter`).

## Structure

- `lib/` — Flutter management UI, models, validation, and token management
- `assets/locales/` — Source locale JSON files (`meta` and `entries`)
- `packages/tokens/` — Generated manifest and locale bundles
- `packages/vazh_flutter/` — Flutter client package and generated typed string accessors (`vazh_strings.g.dart`)
- `scripts/build_vazh.py` — Validates locale entries, builds bundles, and generates Dart string accessors

## Quick Start

```bash
flutter pub get
flutter run -d linux
python3 scripts/build_vazh.py