"""Generates the HTML keyword documentation into docs/keywords and an index page docs/index.html."""
from pathlib import Path

from robot.libdoc import libdoc

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "docs" / "keywords"
OUT.mkdir(parents=True, exist_ok=True)

SOURCES = [
    ("Business keywords (for testers)", ROOT / "resource/Business_Keywords/business_keywords.resource"),
    ("Technical: browser", ROOT / "resource/Technical_Keywords/browser.resource"),
    ("Technical: login", ROOT / "resource/Technical_Keywords/login.resource"),
    ("Technical: catalog", ROOT / "resource/Technical_Keywords/catalog.resource"),
    ("Technical: cart", ROOT / "resource/Technical_Keywords/cart.resource"),
    ("Technical: checkout", ROOT / "resource/Technical_Keywords/checkout.resource"),
    ("Technical: test data library (Python)", ROOT / "libraries/TestData.py"),
]

links = []
for title, source in SOURCES:
    target = OUT / f"{source.stem}.html"
    libdoc(str(source), str(target), name=source.stem)
    links.append(f'<li><a href="keywords/{target.name}">{title}</a></li>')

(ROOT / "docs" / "index.html").write_text(
    "<!doctype html><meta charset='utf-8'><title>Keyword documentation</title>"
    "<h1>Advantage Online Shopping - Keyword Library</h1>"
    "<p>Start with the business keywords; the technical pages are for automation engineers.</p>"
    f"<ul>{''.join(links)}</ul>",
    encoding="utf-8",
)
print("Documentation written to", ROOT / "docs" / "index.html")
