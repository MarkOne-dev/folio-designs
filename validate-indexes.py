#!/usr/bin/env python3
"""Validate engine-specific catalogs (typst/index.json and latex/index.json)."""

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent
ENGINE_INDEXES = [ROOT / "typst" / "index.json", ROOT / "latex" / "index.json"]


def main() -> None:
    total = 0
    for idx_path in ENGINE_INDEXES:
        if not idx_path.exists():
            raise FileNotFoundError(f"Missing engine index: {idx_path}")
        items = json.loads(idx_path.read_text(encoding="utf-8"))
        for item in items:
            for key in ("preset", "sample", "preview"):
                target = ROOT / item[key]
                if not target.exists():
                    raise FileNotFoundError(f"Missing {key} file: {target}")
        total += len(items)
        print(f"OK: {idx_path.relative_to(ROOT)} ({len(items)} entries)")
    print(f"Validated {total} entries across {len(ENGINE_INDEXES)} engines.")


if __name__ == "__main__":
    main()
