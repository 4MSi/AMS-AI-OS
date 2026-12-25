#!/usr/bin/env python3
"""Install only the two first-party AMS skills into a Memoh personal skill directory."""
import argparse
from pathlib import Path
import shutil
import sys

NAMES = ("ams-ui-motion", "ams-design-intelligence")

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--target", type=Path,
                        default=Path("/data/skills/user/personal"))
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    source = Path(__file__).resolve().parents[2]
    pending = []
    for name in NAMES:
        src = source / name / "SKILL.md"
        dst = args.target / name / "SKILL.md"
        if not src.is_file() or not src.read_text(encoding="utf-8").startswith(
                "---\nname: " + name + "\n"):
            parser.error(f"Missing or invalid source: {src}")
        if dst.parent.is_symlink() or dst.is_symlink():
            parser.error(f"Refusing symbolic link: {dst}")
        if dst.exists():
            if dst.read_bytes() != src.read_bytes():
                parser.error(f"Existing skill differs; refusing overwrite: {dst}")
            print(f"UNCHANGED {name}")
        else:
            pending.append((src, dst))
    for src, dst in pending:
        if args.dry_run:
            print(f"WOULD INSTALL {dst}")
            continue
        dst.parent.mkdir(parents=True, exist_ok=True)
        # Exclusive create avoids silently replacing an existing file.
        with src.open("rb") as inp, dst.open("xb") as out:
            shutil.copyfileobj(inp, out)
        if src.read_bytes() != dst.read_bytes():
            raise OSError(f"Verification failed: {dst}")
        print(f"INSTALLED {dst}")
    return 0

if __name__ == "__main__":
    sys.exit(main())
