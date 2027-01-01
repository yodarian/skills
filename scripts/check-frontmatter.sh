#!/usr/bin/env bash
# Fail when any SKILL.md has frontmatter that the Copilot CLI cannot parse
# (for example an unquoted ": " inside a description).
set -euo pipefail

cd "$(dirname "$0")/.."

python3 - <<'PY'
import glob
import sys

import yaml

failed = False
for path in sorted(glob.glob("skills/*/*/SKILL.md")):
    text = open(path, encoding="utf-8").read()
    parts = text.split("---", 2)
    try:
        if not text.startswith("---") or len(parts) < 3:
            raise ValueError("missing frontmatter block")
        meta = yaml.safe_load(parts[1])
        if not isinstance(meta, dict) or not meta.get("name") or not meta.get("description"):
            raise ValueError("name and description are required")
    except Exception as error:
        print(f"FAIL {path}: {error}", file=sys.stderr)
        failed = True

sys.exit(1 if failed else 0)
PY

echo "OK: all SKILL.md frontmatter parses"
