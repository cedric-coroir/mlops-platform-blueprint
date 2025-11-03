#!/usr/bin/env python3
"""Analyse utilisation metrics and suggest new node pool sizes."""

from __future__ import annotations

import json
import sys
from pathlib import Path

import statistics


def load_metrics(path: Path) -> dict:
    with path.open() as handle:
        return json.load(handle)


def suggest_capacity(metrics: dict) -> dict:
    suggestions: dict[str, dict[str, int]] = {}
    for pool, values in metrics.items():
        utilisation = values.get("cpu_utilisation", [])
        desired = values.get("current_desired", 3)
        if not utilisation:
            suggestions[pool] = {"desired": desired, "reason": "no data"}
            continue
        percentile_90 = statistics.quantiles(utilisation, n=10)[-1]
        if percentile_90 < 0.4:
            suggestions[pool] = {"desired": max(1, desired - 1), "reason": "under-utilised"}
        elif percentile_90 > 0.75:
            suggestions[pool] = {"desired": desired + 1, "reason": "approaching capacity"}
        else:
            suggestions[pool] = {"desired": desired, "reason": "within bounds"}
    return suggestions


def main() -> None:
    if len(sys.argv) < 2:
        print("Usage: rightsize_nodepool.py metrics.json")
        sys.exit(1)
    metrics = load_metrics(Path(sys.argv[1]))
    suggestions = suggest_capacity(metrics)
    print(json.dumps(suggestions, indent=2))


if __name__ == "__main__":
    main()
