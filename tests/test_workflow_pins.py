"""Every third-party action is pinned to a commit (see .github/AGENTS.md)."""

import re
from pathlib import Path

GITHUB = Path(__file__).resolve().parent.parent / ".github"
USES = re.compile(r"^\s*(?:- )?uses:\s*(.+?)\s*$")
PINNED = re.compile(r"[\w.-]+/[\w./-]+@[0-9a-f]{40} # v\d+\.\d+\.\d+")


def test_actions_are_pinned_to_a_commit_with_its_version():
    files = [*GITHUB.glob("workflows/*.y*ml"), *GITHUB.glob("actions/*/action.y*ml")]
    uses = [
        (path.name, number, match[1])
        for path in files
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1)
        if (match := USES.match(line))
    ]

    assert uses
    assert [
        entry
        for entry in uses
        if not entry[2].startswith("./") and not PINNED.fullmatch(entry[2])
    ] == []
