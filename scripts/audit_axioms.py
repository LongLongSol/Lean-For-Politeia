#!/usr/bin/env python3
"""Audit every theorem/lemma in Politeia/**/*.lean via `lake env lean --stdin`.

Verifies:
  1. Zero `sorryAx` dependencies.
  2. Zero custom global `axiom` declarations (only standard Lean core axioms
     `propext`, `Classical.choice`, `Quot.sound` are permitted).
"""

from __future__ import annotations

import pathlib
import re
import subprocess
import sys

ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}


def collect_theorems(root: pathlib.Path) -> list[str]:
    names: list[str] = []
    for path in sorted(root.rglob("*.lean")):
        text = path.read_text(encoding="utf-8")
        ns_match = re.search(r"^namespace\s+(\S+)", text, re.M)
        prefix = f"{ns_match.group(1)}." if ns_match else ""
        for match in re.finditer(r"^(?:theorem|lemma)\s+(\w+)", text, re.M):
            names.append(f"{prefix}{match.group(1)}")
    return names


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
    repo = pathlib.Path(__file__).resolve().parent.parent
    theorems = collect_theorems(repo / "Politeia")
    snippet = "import Politeia\n" + "\n".join(f"#print axioms {t}" for t in theorems) + "\n"

    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        input=snippet,
        text=True,
        cwd=repo,
        capture_output=True,
        check=False,
    )
    if proc.returncode != 0:
        sys.stderr.write(proc.stderr)
        sys.stderr.write(proc.stdout)
        return proc.returncode

    entries = parse_entries(proc.stdout)
    pure = 0
    std_only = 0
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
                std_only += 1
        else:
            violations.append(f"Unparsed output: {entry}")

    print(
        f"Audited {len(entries)}/{len(theorems)} theorems: "
        f"{pure} pure zero-axiom, {std_only} standard-core-only, {len(violations)} violations."
    )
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
