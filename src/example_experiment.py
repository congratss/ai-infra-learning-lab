"""A tiny deterministic experiment used to verify the repository workflow."""

from __future__ import annotations

import argparse
import json
import platform
import random
import sys
from pathlib import Path
from typing import Any

import yaml


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--config", type=Path, required=True)
    return parser.parse_args()


def load_config(path: Path) -> dict[str, Any]:
    if not path.is_file():
        raise FileNotFoundError(f"config does not exist: {path}")

    with path.open("r", encoding="utf-8") as file:
        config = yaml.safe_load(file)

    if not isinstance(config, dict) or not isinstance(config.get("experiment"), dict):
        raise ValueError("config must contain an 'experiment' mapping")
    return config


def run(config: dict[str, Any]) -> dict[str, Any]:
    experiment = config["experiment"]
    seed = int(experiment.get("seed", 0))
    values = experiment.get("values")
    if not isinstance(values, list) or not values:
        raise ValueError("experiment.values must be a non-empty list")

    numeric_values = [float(value) for value in values]
    random.seed(seed)
    return {
        "experiment": str(experiment.get("name", "unnamed")),
        "seed": seed,
        "count": len(numeric_values),
        "sum": sum(numeric_values),
        "sum_of_squares": sum(value * value for value in numeric_values),
        "deterministic_probe": random.random(),
        "python": platform.python_version(),
    }


def main() -> int:
    args = parse_args()
    result = run(load_config(args.config))
    print(json.dumps(result, ensure_ascii=False, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    sys.exit(main())
