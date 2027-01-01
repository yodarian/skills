#!/usr/bin/env python3
"""Align Markdown tables in place. Everything outside tables is left untouched.

Usage:
  format-markdown-tables.py FILE...          rewrite files
  format-markdown-tables.py --check FILE...  exit 1 when a file would change

Files matching a prefix listed in `.tableignore` at the repository root (skills
kept as published upstream) are skipped.
"""
import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DELIMITER_CELL = re.compile(r"^:?-+:?$")
FENCE = re.compile(r"^\s*(```|~~~)")


def width(text):
    return sum(2 if unicodedata.east_asian_width(c) in "WF" else 1 for c in text)


def split_row(line):
    body = line.strip()
    if body.startswith("|"):
        body = body[1:]
    if body.endswith("|") and not body.endswith("\\|"):
        body = body[:-1]
    cells, current, in_code, i = [], "", False, 0
    while i < len(body):
        char = body[i]
        if char == "\\" and i + 1 < len(body):
            current += body[i : i + 2]
            i += 2
            continue
        if char == "`":
            in_code = not in_code
        if char == "|" and not in_code:
            cells.append(current.strip())
            current = ""
        else:
            current += char
        i += 1
    cells.append(current.strip())
    return cells


def is_row(line):
    return line.lstrip().startswith("|")


def is_delimiter(line):
    cells = split_row(line)
    return is_row(line) and all(DELIMITER_CELL.match(c) for c in cells)


def align_of(cell):
    left, right = cell.startswith(":"), cell.endswith(":")
    if left and right:
        return "center"
    return "right" if right else "left-explicit" if left else "left"


def format_table(lines):
    indent = lines[0][: len(lines[0]) - len(lines[0].lstrip())]
    rows = [split_row(line) for line in lines]
    columns = len(rows[0])
    rows = [(r + [""] * columns)[:columns] for r in rows]
    aligns = [align_of(c) for c in rows[1]]
    widths = [
        max(3, *(width(rows[r][c]) for r in range(len(rows)) if r != 1))
        for c in range(columns)
    ]

    def pad(text, size, align):
        gap = size - width(text)
        if align == "right":
            return " " * gap + text
        if align == "center":
            return " " * (gap // 2) + text + " " * (gap - gap // 2)
        return text + " " * gap

    def delimiter(size, align):
        if align == "center":
            return ":" + "-" * (size - 2) + ":"
        if align == "right":
            return "-" * (size - 1) + ":"
        return ":" + "-" * (size - 1) if align == "left-explicit" else "-" * size

    out = []
    for index, row in enumerate(rows):
        if index == 1:
            cells = [delimiter(widths[c], aligns[c]) for c in range(columns)]
        else:
            cells = [pad(row[c], widths[c], aligns[c]) for c in range(columns)]
        out.append(indent + "| " + " | ".join(cells) + " |")
    return out


def format_text(text):
    lines = text.split("\n")
    out, i, in_fence = [], 0, False
    while i < len(lines):
        line = lines[i]
        if FENCE.match(line):
            in_fence = not in_fence
        if not in_fence and is_row(line) and i + 1 < len(lines) and is_delimiter(lines[i + 1]):
            j = i
            while j < len(lines) and is_row(lines[j]):
                j += 1
            out.extend(format_table(lines[i:j]))
            i = j
            continue
        out.append(line)
        i += 1
    return "\n".join(out)


def ignored(path):
    ignore_file = ROOT / ".tableignore"
    if not ignore_file.exists():
        return False
    try:
        relative = path.resolve().relative_to(ROOT).as_posix()
    except ValueError:
        return False
    prefixes = [
        line.strip()
        for line in ignore_file.read_text().splitlines()
        if line.strip() and not line.startswith("#")
    ]
    return any(relative.startswith(prefix) for prefix in prefixes)


def main(argv):
    check = "--check" in argv
    files = [Path(a) for a in argv if a != "--check"]
    changed = []
    for path in files:
        if not path.is_file() or ignored(path):
            continue
        original = path.read_text(encoding="utf-8")
        formatted = format_text(original)
        if formatted != original:
            changed.append(path)
            if not check:
                path.write_text(formatted, encoding="utf-8")
    if check:
        for path in changed:
            print(f"FAIL {path}: tables are not aligned", file=sys.stderr)
        return 1 if changed else 0
    return 0


sys.exit(main(sys.argv[1:]))
