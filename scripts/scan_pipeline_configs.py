#!/usr/bin/env python3
"""Placeholder scanner ensuring pipeline configs contain required annotations."""

from __future__ import annotations

from pathlib import Path

REQUIRED_STRINGS = ["policy", "Argo"]


def scan(path: Path) -> list[str]:
    missing: list[str] = []
    for file in path.rglob("*.yaml"):
        text = file.read_text()
        for needle in REQUIRED_STRINGS:
            if needle not in text:
                missing.append(f"{file}: missing '{needle}'")
    return missing


if __name__ == "__main__":
    root = Path("pipelines")
    failures = scan(root)
    if failures:
        raise SystemExit("\n".join(failures))
    print("Pipeline configuration scan complete.")
