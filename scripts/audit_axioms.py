#!/usr/bin/env python3
"""Audit every theorem/lemma in Politeia/**/*.lean via `lake env lean --stdin`.

Verifies:
  1. Zero `sorryAx` dependencies and zero source-level `sorry` tokens.
  2. Zero custom global `axiom` declarations (only standard Lean core axioms
     `propext`, `Classical.choice`, `Quot.sound` are permitted).
"""

from __future__ import annotations

import argparse
import pathlib
import re
import subprocess
import sys

ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}


def collect_theorems(root: pathlib.Path) -> tuple[list[str], list[str]]:
    names: list[str] = []
    sorry_hits: list[str] = []
    for path in sorted(root.rglob("*.lean")):
        text = path.read_text(encoding="utf-8")
        # Strip block and line comments for static sorry scan
        no_block = re.sub(r"/-.*?-/", "", text, flags=re.S)
        for lineno, raw_line in enumerate(no_block.splitlines(), 1):
            code = raw_line.split("--", 1)[0]
            if re.search(r"\bsorry\b", code):
                sorry_hits.append(f"{path.relative_to(root.parent)}:{lineno}")
        ns_match = re.search(r"^namespace\s+(\S+)", text, re.M)
        prefix = f"{ns_match.group(1)}." if ns_match else ""
        for match in re.finditer(r"^(?:theorem|lemma)\s+(\w+)", text, re.M):
            names.append(f"{prefix}{match.group(1)}")
    return names, sorry_hits


def parse_entries(stdout: str) -> list[str]:
    entries: list[str] = []
    for raw in stdout.splitlines():
        line = raw.strip()
        if not line:
            continue
        if line.startswith("'"):
            entries.append(line)
        elif entries:
            entries[-1] += " " + line
    return entries


def main() -> int:
    parser = argparse.ArgumentParser(description="Audit Lean 4 axioms across Politeia.")
    parser.add_argument(
        "--verbose",
        action="store_true",
        help="Print theorems that depend on standard Lean core axioms.",
    )
    args = parser.parse_args()

    repo = pathlib.Path(__file__).resolve().parent.parent
    theorems, sorry_hits = collect_theorems(repo / "Politeia")
    if sorry_hits:
        print(f"ERROR: source-level `sorry` found at: {', '.join(sorry_hits)}", file=sys.stderr)
        return 1

    snippet = "import Politeia\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n"

    try:
        proc = subprocess.run(
            ["lake", "env", "lean", "--stdin"],
            input=snippet,
            text=True,
            encoding="utf-8",
            cwd=repo,
            capture_output=True,
            check=False,
        )
    except FileNotFoundError:
        print("ERROR: `lake` not found on PATH. Install Lean 4 via elan first.", file=sys.stderr)
        return 1

    if proc.returncode != 0:
        sys.stderr.write(proc.stderr)
        sys.stderr.write(proc.stdout)
        return proc.returncode

    entries = parse_entries(proc.stdout)
    pure = 0
    std_entries: list[str] = []
    violations: list[str] = []

    for entry in entries:
        if "does not depend on any axioms" in entry:
            pure += 1
        elif "depends on axioms:" in entry:
            bracket = entry.split("[", 1)[1].rsplit("]", 1)[0]
            axioms = [a.strip() for a in bracket.split(",") if a.strip()]
            extra = [a for a in axioms if a not in ALLOWED_AXIOMS]
            if extra:
                violations.append(f"{entry} (disallowed: {extra})")
            else:
                std_entries.append(entry)
        else:
            violations.append(f"Unparsed output: {entry}")

    print(
        f"Audited {len(entries)}/{len(theorems)} theorems: "
        f"{pure} pure zero-axiom, {len(std_entries)} standard-core-only, {len(violations)} violations."
    )
    if args.verbose and std_entries:
        print("Standard-core-only theorems:")
        for e in std_entries:
            print(f"  {e}")
    if len(entries) != len(theorems):
        print("ERROR: theorem count mismatch.", file=sys.stderr)
        return 1
    if violations:
        for v in violations:
            print(f"VIOLATION: {v}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
