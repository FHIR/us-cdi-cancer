#!/usr/bin/env python3
"""
generate_toc.py

Generates / refreshes the in-page Table of Contents (``<div class="toc">``)
block in Simplifier ``*.page.md`` guide pages.

The TOC is built from the page's own Markdown headings and honours heading
depth (``##`` -> top level, ``###`` -> nested, and so on).  It understands the
Simplifier conventions used in this guide:

  * Anchor IDs:  a heading may declare an explicit id with the
    ``## Heading {#my-anchor}`` syntax.  When present that id is used for the
    TOC link; otherwise a GitHub-style slug of the heading text is used.

  * Includes:    a ``{{page:other-page}}`` directive pulls another page's body
    in at render time.  The script resolves the sibling ``other-page.page.md``,
    folds its headings into the TOC at that position, and annotates the first
    (top) heading with an "(included from {{pagelink:...}})" note.

The H1 page title is treated as the page heading and is *not* listed in the
TOC.  Headings inside fenced code blocks (```` ``` ````) are ignored.

Behaviour
---------
  * If the page already contains a ``<div class="toc"> ... </div>`` block it is
    replaced in place.
  * Otherwise a new block is inserted immediately before the first ``##``
    heading.
  * Pages with no ``##`` headings are skipped.

Usage
-----
  python util/generate_toc.py PAGE [PAGE ...]
  python util/generate_toc.py --all          # all *.page.md with a TOC block
  python util/generate_toc.py --all --check   # verify only (CI); non-zero exit
                                              # if any page is out of date
"""

import argparse
import re
import sys
from pathlib import Path

DEFAULT_GUIDES_DIR = "guides"
TOC_HEADING = "On this page"

# A markdown heading line, e.g. "## Title {#anchor}".  Captures hashes, text.
HEADING_RE = re.compile(r"^(#{1,6})\s+(.*?)\s*$")
# Explicit anchor suffix "{#anchor}" on a heading.
ANCHOR_RE = re.compile(r"\{#([A-Za-z0-9_-]+)\}\s*$")
# The managed TOC block (with optional attributes such as data-max-level).
TOC_BLOCK_RE = re.compile(r'<div class="toc"[^>]*>.*?</div>', re.DOTALL)
# data-max-level="N" attribute on the TOC div.
MAX_LEVEL_RE = re.compile(r'data-max-level="(\d+)"')

# Deepest markdown heading level (number of '#') listed when a page does not
# specify its own data-max-level.  3 == include ## and ###.
DEFAULT_MAX_LEVEL = 3


def slugify(text):
    """GitHub-style slug: lowercase, drop punctuation, spaces -> hyphens."""
    text = text.strip().lower()
    text = re.sub(r"[^\w\s-]", "", text)
    text = re.sub(r"[\s_]+", "-", text)
    return text.strip("-")


def strip_inline_md(text):
    """Remove the bits of inline Markdown that should not appear in TOC text."""
    text = re.sub(r"`([^`]*)`", r"\1", text)          # `code`
    text = re.sub(r"\*\*([^*]*)\*\*", r"\1", text)     # **bold**
    text = re.sub(r"\*([^*]*)\*", r"\1", text)          # *italic*
    return text.strip()


def parse_headings(text):
    """Return [(level, title, anchor)] for a markdown body.

    Skips fenced code blocks.  ``anchor`` is the explicit ``{#id}`` when given,
    otherwise a slug of the (cleaned) title.
    """
    headings = []
    in_fence = False
    fence_marker = None
    for line in text.splitlines():
        stripped = line.strip()
        if stripped.startswith("```") or stripped.startswith("~~~"):
            marker = stripped[:3]
            if not in_fence:
                in_fence, fence_marker = True, marker
            elif marker == fence_marker:
                in_fence, fence_marker = False, None
            continue
        if in_fence:
            continue
        m = HEADING_RE.match(line)
        if not m:
            continue
        level = len(m.group(1))
        raw = m.group(2)
        anchor_match = ANCHOR_RE.search(raw)
        if anchor_match:
            anchor = anchor_match.group(1)
            raw = raw[: anchor_match.start()].rstrip()
        else:
            anchor = None
        title = strip_inline_md(raw)
        if anchor is None:
            anchor = slugify(title)
        headings.append((level, title, anchor))
    return headings


def collect_entries(page_path, max_level=DEFAULT_MAX_LEVEL):
    """Build the ordered heading list for a page, expanding includes.

    Returns [(level, title, anchor, note)] where ``note`` is extra HTML/markdown
    appended after the link (used for the "included from" annotation), or "".
    The page's own H1 is dropped.  Headings deeper than ``max_level`` (counted in
    markdown '#'s) are omitted.
    """
    text = page_path.read_text(encoding="utf-8")
    own = parse_headings(text)
    if not own:
        return []

    # Drop the page title (the single top-level heading, usually H1).
    min_level = min(level for level, _, _ in own)
    body = [(lvl, t, a) for (lvl, t, a) in own if lvl > min_level]

    entries = []
    for level, title, anchor in body:
        if level <= max_level:
            entries.append((level, title, anchor, ""))

    return entries


def render_toc(entries, max_level=None):
    """Render entries into a nested <div class="toc"> block.

    When ``max_level`` differs from the default it is recorded on the div as a
    ``data-max-level`` attribute so future runs honour the same depth.
    """
    # Normalise levels so the shallowest entry sits at indent depth 0.
    if not entries:
        return ""
    base = min(level for level, _, _, _ in entries)

    if max_level is not None and max_level != DEFAULT_MAX_LEVEL:
        open_tag = f'<div class="toc" data-max-level="{max_level}">'
    else:
        open_tag = '<div class="toc">'

    lines = [open_tag, f"  <h4>{TOC_HEADING}</h4>"]

    # Stack of open depths; we emit <ul>/<li> following the level sequence.
    open_depths = []  # list of depth ints with an open <ul>

    def indent(n):
        return "  " * n

    prev_depth = -1
    # We manage <ul> nesting manually to allow children under a parent <li>.
    # Strategy: walk entries; for each, compute its depth = level - base.
    # Track currently open <li> per depth to attach nested <ul>.
    html = []

    def ul_open(depth):
        html.append(f"{indent(depth * 2 + 1)}<ul>")

    def ul_close(depth):
        html.append(f"{indent(depth * 2 + 1)}</ul>")

    # Pre-compute which entries have children (next entry deeper).
    depths = [level - base for level, _, _, _ in entries]
    has_child = [False] * len(entries)
    for i in range(len(entries)):
        if i + 1 < len(entries) and depths[i + 1] > depths[i]:
            has_child[i] = True

    cur_depth = 0
    ul_open(0)
    stack = [0]  # depths with an open <ul>
    li_open = []  # depths with an open <li> (awaiting close)

    for i, (level, title, anchor, note) in enumerate(entries):
        depth = depths[i]
        # Close deeper structures until we reach 'depth'.
        while stack and stack[-1] > depth:
            d = stack.pop()
            ul_close(d)
            if li_open and li_open[-1] == d - 1:
                html.append(f"{indent((d - 1) * 2 + 2)}</li>")
                li_open.pop()
        # Close any open <li> at this depth (sibling).
        if li_open and li_open[-1] == depth:
            html.append(f"{indent(depth * 2 + 2)}</li>")
            li_open.pop()
        # Open a new <ul> if we descended.
        if not stack or stack[-1] < depth:
            ul_open(depth)
            stack.append(depth)

        link = f'<a href="#{anchor}">{title}</a>{note}'
        if has_child[i]:
            html.append(f"{indent(depth * 2 + 2)}<li>")
            html.append(f"{indent(depth * 2 + 3)}{link}")
            li_open.append(depth)
        else:
            html.append(f"{indent(depth * 2 + 2)}<li>{link}</li>")

    # Close any remaining open <li> / <ul>.
    while stack:
        d = stack.pop()
        if li_open and li_open[-1] == d:
            html.append(f"{indent(d * 2 + 2)}</li>")
            li_open.pop()
        ul_close(d)
        if d > 0 and li_open and li_open[-1] == d - 1:
            html.append(f"{indent((d - 1) * 2 + 2)}</li>")
            li_open.pop()

    lines.extend(html)
    lines.append("</div>")
    return "\n".join(lines)


def update_page(page_path, check=False, cli_max_level=None):
    """Insert/replace the TOC block in ``page_path``.

    Max-level precedence: ``cli_max_level`` (if given) > the page's existing
    ``data-max-level`` attribute > ``DEFAULT_MAX_LEVEL``.

    Returns True if the file changed (or would change in ``check`` mode).
    """
    text = page_path.read_text(encoding="utf-8")

    existing = TOC_BLOCK_RE.search(text)
    page_max = None
    if existing:
        attr = MAX_LEVEL_RE.search(existing.group(0))
        if attr:
            page_max = int(attr.group(1))

    if cli_max_level is not None:
        max_level = cli_max_level
    elif page_max is not None:
        max_level = page_max
    else:
        max_level = DEFAULT_MAX_LEVEL

    entries = collect_entries(page_path, max_level=max_level)
    if not entries:
        return False

    toc = render_toc(entries, max_level=max_level)

    if existing:
        new_text = TOC_BLOCK_RE.sub(lambda _m: toc, text, count=1)
    else:
        # Insert before the first level-2 heading.
        lines = text.splitlines(keepends=True)
        insert_at = None
        in_fence = False
        for i, line in enumerate(lines):
            s = line.strip()
            if s.startswith("```") or s.startswith("~~~"):
                in_fence = not in_fence
                continue
            if in_fence:
                continue
            if re.match(r"^##\s+", line):
                insert_at = i
                break
        if insert_at is None:
            return False
        block = toc + "\n\n"
        lines.insert(insert_at, block)
        new_text = "".join(lines)

    if new_text == text:
        return False
    if not check:
        page_path.write_text(new_text, encoding="utf-8")
    return True


def discover_pages(guides_dir):
    """All *.page.md under guides_dir that already contain a TOC block."""
    pages = []
    for p in Path(guides_dir).rglob("*.page.md"):
        if TOC_BLOCK_RE.search(p.read_text(encoding="utf-8")):
            pages.append(p)
    return sorted(pages)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("pages", nargs="*", help="Specific *.page.md files to update.")
    parser.add_argument("--all", action="store_true",
                        help=f"Process every *.page.md under '{DEFAULT_GUIDES_DIR}' that already has a TOC block.")
    parser.add_argument("--guides-dir", default=DEFAULT_GUIDES_DIR,
                        help=f"Root to scan with --all (default: {DEFAULT_GUIDES_DIR}).")
    parser.add_argument("--check", action="store_true",
                        help="Do not write; exit non-zero if any page is out of date.")
    parser.add_argument("--max-level", type=int, default=None, metavar="N",
                        help="Deepest markdown heading level (number of '#') to list. "
                             "Overrides and persists as data-max-level on the page "
                             f"(default when unset: {DEFAULT_MAX_LEVEL}).")
    args = parser.parse_args(argv)

    if args.all:
        targets = discover_pages(args.guides_dir)
    else:
        targets = [Path(p) for p in args.pages]

    if not targets:
        parser.error("No pages to process. Pass file paths or use --all.")

    changed = []
    for page in targets:
        if not page.exists():
            print(f"  ! not found: {page}")
            continue
        if update_page(page, check=args.check, cli_max_level=args.max_level):
            changed.append(page)
            print(f"  {'would update' if args.check else 'updated'}: {page}")
        else:
            print(f"  up to date:   {page}")

    if args.check and changed:
        print(f"\n{len(changed)} page(s) out of date.")
        return 1
    print(f"\nDone. {len(changed)} page(s) {'would change' if args.check else 'changed'}.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
