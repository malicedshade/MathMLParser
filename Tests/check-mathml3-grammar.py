#!/usr/bin/env python3
"""Audit the element inventory and compare shared XCTest fixtures offline."""

from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import plistlib
import re
import subprocess
from xml.etree import ElementTree

tests = Path(__file__).resolve().parent
resources = tests / "Resources" / "MathML3"
with (resources / "GrammarFixtures.plist").open("rb") as fixture_file:
    grammar_fixtures = plistlib.load(fixture_file)
element_fixtures = json.loads((resources / "ElementFixtures.json").read_text(encoding="utf-8"))

namespace = {"rng": "http://relaxng.org/ns/structure/1.0"}
schema_elements = {
    element.attrib["name"]
    for module in resources.glob("mathml3-*.rng")
    for element in ElementTree.parse(module).findall(".//rng:element[@name]", namespace)
}
coverage = (tests.parent / "MATHML3_AST_COVERAGE.md").read_text(encoding="utf-8")
covered_elements = set(re.findall(r"^\| `([^`]+)` \|", coverage, re.MULTILINE))
fixture_elements = {fixture["element"] for fixture in element_fixtures}
if len(element_fixtures) != len(fixture_elements):
    raise SystemExit("Duplicate element fixtures")
for label, names in (("coverage checklist", covered_elements), ("element fixtures", fixture_elements)):
    if names != schema_elements:
        raise SystemExit(f"{label}: missing {sorted(schema_elements - names)}; extra {sorted(names - schema_elements)}")


def check_fixture(fixture):
    if "xml" in fixture:
        document = fixture["xml"]
    else:
        document = f'<math xmlns="http://www.w3.org/1998/Math/MathML">{fixture["body"]}</math>'
    if "element" in fixture:
        tag = "{http://www.w3.org/1998/Math/MathML}" + fixture["element"]
        if next(ElementTree.fromstring(document).iter(tag), None) is None:
            return [f"Fixture is missing the expected MathML element: {tag}"]

    failures = []
    for schema, accepted in zip(("mathml3.rng", "strict-content.rng"), fixture["schema"], strict=True):
        result = subprocess.run(
            ["xmllint", "--nonet", "--noout", "--relaxng", str(resources / schema), "-"],
            input=document,
            text=True,
            capture_output=True,
            check=False,
        )
        if result.returncode != (0 if accepted else 3):
            failures.append(f"{schema}: {document}\n{result.stderr.strip()}")
    return failures


with ThreadPoolExecutor(max_workers=8) as pool:
    failures = [failure for results in pool.map(check_fixture, grammar_fixtures + element_fixtures)
                for failure in results]
if failures:
    raise SystemExit("\n".join(failures))
print(f"{len(element_fixtures)} named elements and {len(grammar_fixtures)} rule fixtures matched both offline schemas.")
