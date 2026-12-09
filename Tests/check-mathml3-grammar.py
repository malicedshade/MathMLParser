#!/usr/bin/env python3
"""Compare the shared XCTest fixtures against the pinned schemas offline."""

import plistlib
from pathlib import Path
import subprocess

resources = Path(__file__).resolve().parent / "Resources" / "MathML3"
with (resources / "GrammarFixtures.plist").open("rb") as fixture_file:
    fixtures = plistlib.load(fixture_file)

schemas = ("mathml3.rng", "strict-content.rng")
failures = []
for fixture in fixtures:
    body = fixture["body"]
    document = f'<math xmlns="http://www.w3.org/1998/Math/MathML">{body}</math>'
    for schema, accepted in zip(schemas, fixture["schema"], strict=True):
        result = subprocess.run(
            ["xmllint", "--nonet", "--noout", "--relaxng", str(resources / schema), "-"],
            input=document,
            text=True,
            capture_output=True,
            check=False,
        )
        if result.returncode != (0 if accepted else 3):
            failures.append(f"{schema}: {body}\n{result.stderr.strip()}")
if failures:
    raise SystemExit("\n".join(failures))
print(f"{len(fixtures)} shared fixtures matched both offline MathML 3 schemas.")
