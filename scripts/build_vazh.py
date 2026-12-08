#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import re
from pathlib import Path

PLACEHOLDER_RE = re.compile(r"\{([a-z][a-z0-9_]*)\}")
KEY_RE = re.compile(r"^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*){2,}$")


def to_camel_case(key: str) -> str:
    parts = re.split(r"[._]+", key.strip())
    parts = [p for p in parts if p]
    if not parts:
        return "key"
    first = parts[0].lower()
    rest = [p[:1].upper() + p[1:].lower() for p in parts[1:]]
    return first + "".join(rest)


def extract_placeholders(text: str) -> list[str]:
    seen: list[str] = []
    for match in PLACEHOLDER_RE.finditer(text):
        name = match.group(1)
        if name not in seen:
            seen.append(name)
    return seen


def main() -> None:
    parser = argparse.ArgumentParser(description="Build Vazh bundles and Dart typed strings.")
    parser.add_argument("--root", default=".", help="Project root directory")
    parser.add_argument(
        "--include-unapproved",
        action="store_true",
        help="Include draft and needs_review entries in output bundles",
    )
    args = parser.parse_args()

    root = Path(args.root).resolve()
    locales_dir = root / "assets" / "locales"
    tokens_dir = root / "packages" / "tokens"
    bundles_dir = tokens_dir / "bundles"
    generated_dart = (
        root
        / "packages"
        / "vazh_flutter"
        / "lib"
        / "src"
        / "generated"
        / "vazh_strings.g.dart"
    )

    bundles_dir.mkdir(parents=True, exist_ok=True)
    generated_dart.parent.mkdir(parents=True, exist_ok=True)

    locale_files = sorted(locales_dir.glob("*.json"))
    if not locale_files:
        raise SystemExit(f"No locale JSON files found in {locales_dir}")

    documents: dict[str, dict] = {}
    errors: list[str] = []

    for path in locale_files:
        data = json.loads(path.read_text(encoding="utf-8"))
        meta = data.get("meta", {})
        entries = data.get("entries", {})
        locale = meta.get("locale") or path.stem
        documents[locale] = {"meta": meta, "entries": entries}

        for key, entry in entries.items():
            if not KEY_RE.match(key):
                errors.append(f"[{locale}] Invalid key pattern: {key}")
            value = entry.get("value", "")
            declared_params = list(entry.get("params") or [])
            found_placeholders = extract_placeholders(value)

            if set(declared_params) != set(found_placeholders):
                errors.append(
                    f"[{locale}] Param mismatch in {key}: "
                    f"placeholders={found_placeholders}, params={declared_params}"
                )

    if errors:
        print("Validation errors found:")
        for err in errors:
            print("  -", err)
        raise SystemExit(1)

    default_locale = None
    for loc, doc in documents.items():
        if doc["meta"].get("isSource") is True:
            default_locale = loc
            break
    if default_locale is None:
        default_locale = "fa" if "fa" in documents else sorted(documents.keys())[0]

    ordered_locales = [default_locale] + [
        loc for loc in sorted(documents.keys()) if loc != default_locale
    ]

    bundle_version = (
        documents[default_locale]["meta"].get("version")
        or (root / "VERSION").read_text(encoding="utf-8").strip()
        if (root / "VERSION").exists()
        else "0.1.0"
    )

    manifest_bundles: dict[str, str] = {}
    key_params_map: dict[str, list[str]] = {}

    for loc in ordered_locales:
        doc = documents[loc]
        meta = doc["meta"]
        entries = doc["entries"]
        strings_out: dict[str, str] = {}

        for key, entry in entries.items():
            status = entry.get("status", "draft")
            if args.include_unapproved or status == "approved":
                strings_out[key] = entry.get("value", "")
                if key not in key_params_map:
                    key_params_map[key] = list(entry.get("params") or [])

        bundle_payload = {
            "locale": loc,
            "direction": meta.get("direction", "rtl" if loc.startswith("fa") else "ltr"),
            "version": meta.get("version", bundle_version),
            "strings": strings_out,
        }

        bundle_rel = f"bundles/{loc}.bundle.json"
        (tokens_dir / bundle_rel).write_text(
            json.dumps(bundle_payload, ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )
        manifest_bundles[loc] = bundle_rel

    manifest_payload = {
        "name": "vazh",
        "version": bundle_version,
        "defaultLocale": default_locale,
        "locales": ordered_locales,
        "bundles": manifest_bundles,
    }
    (tokens_dir / "manifest.json").write_text(
        json.dumps(manifest_payload, ensure_ascii=False, indent=2) + "\n",
        encoding="utf-8",
    )

    lines: list[str] = [
        "// GENERATED CODE - DO NOT MODIFY BY HAND",
        "// Auto-generated from assets/locales/*.json",
        "",
        "import '../vazh_client.dart';",
        "",
        "class VazhStrings {",
        "  final VazhClient _client;",
        "",
        "  const VazhStrings(this._client);",
        "",
    ]

    for key in sorted(key_params_map.keys()):
        member_name = to_camel_case(key)
        params = key_params_map[key]
        if not params:
            lines.append(f"  String get {member_name} => _client.translate('{key}');")
            lines.append("")
        else:
            args_decl = ", ".join(f"required Object {p}" for p in params)
            params_map = ", ".join(f"'{p}': {p}" for p in params)
            lines.append(f"  String {member_name}({{{args_decl}}}) {{")
            lines.append("    return _client.translate(")
            lines.append(f"      '{key}',")
            lines.append(f"      params: {{{params_map}}},")
            lines.append("    );")
            lines.append("  }")
            lines.append("")

    lines.extend([
        "}",
        "",
        "extension VazhClientStringsExtension on VazhClient {",
        "  VazhStrings get strings => VazhStrings(this);",
        "}",
        "",
    ])

    generated_dart.write_text("\n".join(lines), encoding="utf-8")
    print(f"Generated {len(ordered_locales)} bundles and {generated_dart.relative_to(root)}")


if __name__ == "__main__":
    main()
