#!/usr/bin/env python3
"""Attach the user's already compiled, pinned packages to a fresh Lake checkout."""
import json
from pathlib import Path
import subprocess
import sys

project = Path(__file__).resolve().parents[1]
mathlib = (Path(sys.argv[1]) / "mathlib").resolve()
packages = project / ".lake" / "packages"
packages.mkdir(parents=True, exist_ok=True)
manifest = json.loads((project / "lake-manifest.json").read_text())

for entry in manifest["packages"]:
    name = entry["name"]
    dest = packages / name
    source = mathlib if name == "mathlib" else mathlib / ".lake" / "packages" / name
    checkout = dest if dest.exists() else source
    actual = subprocess.check_output(["git", "-C", str(checkout), "rev-parse", "HEAD"], text=True).strip()
    if actual != entry["rev"]:
        sys.exit(f"{name} has revision {actual}, expected {entry['rev']}")
    if not dest.exists():
        dest.symlink_to(source, target_is_directory=True)
