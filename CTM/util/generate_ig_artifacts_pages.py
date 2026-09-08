#!/usr/bin/env python3
"""
generate_artifacts.py

Populates the Simplifier guide *artifacts* folder from the compiled FSH output
(``fsh-generated/resources``).  It is a standalone build helper — run it after
SUSHI to (re)generate the artifact pages, index pages and ``toc.yaml`` files
that Simplifier.net needs.

What it does
------------
  1. Scans ``fsh-generated/resources`` for FHIR JSON resources.
  2. Classifies each resource:
       - Conformance/definitional resources (CapabilityStatement,
         StructureDefinition profiles, ValueSet, CodeSystem, …) each get their
         own typed sub-folder.
       - StructureDefinitions with ``kind: logical`` go to a Logical Models
         folder.
       - Everything else (Observation, Condition, Patient, … instances) is an
         *example*.
  3. Fully regenerates each managed sub-folder (clean slate) with:
       - one ``<page>.page.md`` per resource,
       - an ``index.page.md`` (FQL listing for typed folders, child listing for
         examples),
       - a ``toc.yaml``.
  4. Regenerates the artifacts ``index.page.md`` and root ``toc.yaml``.

Only the *managed* artifact sub-folders are touched; any other hand-authored
files living under ``artifacts/`` are left alone.

Usage
-----
  python util/generate_artifacts.py
  python util/generate_artifacts.py --resources-dir fsh-generated/resources \\
                                    --artifacts-dir guides/uscdi-plus-ctm/ig/artifacts
"""

import argparse
import json
import shutil
from pathlib import Path

# =============================================================================
# Configuration
# =============================================================================

DEFAULT_RESOURCES_DIR = "fsh-generated/resources"
DEFAULT_ARTIFACTS_DIR = "guides/uscdi-plus-ctm/ig/artifacts"

# Conformance / definitional resource types that get their own typed folder.
# Each entry: resourceType -> dict(folder, display, order, render)
#   folder  : sub-folder name under artifacts/
#   display : name shown in the artifacts toc.yaml
#   order   : sort order within the artifacts toc (examples come last)
#   render  : Simplifier page-template used to render the resource body
ARTIFACT_TYPES = {
    "CapabilityStatement": dict(folder="capabilitystatement", display="CapabilityStatement", order=10, render="resource-view-render"),
    "StructureDefinition": dict(folder="resourceprofiles",    display="Resource Profiles",   order=20, render="resource-view-tree"),
    "OperationDefinition": dict(folder="operationdefinitions", display="Operation Definitions", order=30, render="resource-view-render"),
    "SearchParameter":     dict(folder="searchparameters",    display="Search Parameters",   order=40, render="resource-view-render"),
    "ValueSet":            dict(folder="valuesets",           display="Value Sets",          order=50, render="resource-view-render"),
    "CodeSystem":          dict(folder="codesystems",         display="Code Systems",        order=51, render="resource-view-render"),
    "ConceptMap":          dict(folder="conceptmaps",         display="Concept Maps",        order=52, render="resource-view-render"),
    "NamingSystem":        dict(folder="namingsystems",       display="Naming Systems",      order=53, render="resource-view-render"),
}

# StructureDefinitions with kind == "logical" are routed here instead.
LOGICAL_CONFIG = dict(folder="logicalmodels", display="Logical Models", order=25, render="resource-view-logical")

# Catch-all for everything that is not a typed conformance resource.
EXAMPLES_CONFIG = dict(folder="examples", display="Examples", order=900)


# =============================================================================
# Resource parsing
# =============================================================================

def parse_resource(path):
    """Return {resourceType, id, url, kind, stem} for a FHIR JSON file, or None."""
    if path.suffix.lower() != ".json":
        return None
    try:
        with open(path, "r", encoding="utf-8") as f:
            res = json.load(f)
    except (json.JSONDecodeError, OSError) as e:
        print(f"  ! Skipping {path.name}: {e}")
        return None

    rt = res.get("resourceType")
    rid = res.get("id")
    if not rt or not rid:
        return None

    return {
        "resourceType": rt,
        "id": rid,
        "url": res.get("url", ""),
        "kind": res.get("kind", ""),
        "stem": path.stem,  # FSH names files "<ResourceType>-<id>"
    }


def classify(info):
    """Return (folder_key, config) for a resource.

    folder_key is the folder name; config is the matching dict (ARTIFACT_TYPES
    entry, LOGICAL_CONFIG or EXAMPLES_CONFIG).
    """
    rt = info["resourceType"]
    if rt == "StructureDefinition" and info["kind"] == "logical":
        return LOGICAL_CONFIG["folder"], LOGICAL_CONFIG
    cfg = ARTIFACT_TYPES.get(rt)
    if cfg:
        return cfg["folder"], cfg
    return EXAMPLES_CONFIG["folder"], EXAMPLES_CONFIG


# =============================================================================
# Page builders  (plain strings: Simplifier uses literal {{ }} placeholders)
# =============================================================================

def build_example_page(info):
    return (
        "---\n"
        f"topic: example-{info['id']}\n"
        f"subject: {info['resourceType']}/{info['id']}\n"
        "expand: yes\n"
        "---\n"
        "\n"
        "## {{page-title}}\n"
        "\n"
        "{{page:Resource-View-Example}}\n"
    )


def build_conformance_page(info, cfg):
    lines = [
        "---",
        f"topic: {info['resourceType']}-{info['id']}",
    ]
    if info["url"]:
        lines.append(f"canonical: {info['url']}")
    lines += [
        "expand: 2",
        "---",
        "",
        "## {{page-title}}",
        "",
        "  {{page:Resource-Meta-Table}}",
        "",
        "  {{page:FQL-get-resource-description}}",
        "",
        "  {{page:" + cfg["render"] + "}}",
        "",
    ]
    return "\n".join(lines)


def build_conformance_index(resource_type):
    """FQL listing page for a typed conformance folder."""
    return (
        "---\n"
        f"topic: {resource_type}-index\n"
        "---\n"
        "\n"
        "## {{page-title}}\n"
        "\n"
        "<fql>\n"
        "\tfrom\n"
        f"\t\t{resource_type}\n"
        "\tselect\n"
        "\t\tName: '{{pagelink:" + resource_type + "-' + id + '}}',\n"
        "\t\tDescription: description,\n"
        "\t\tCanonical: url\n"
        "\torder by\n"
        "\t\tName\n"
        "</fql>\n"
    )


def build_examples_index():
    return (
        "---\n"
        "topic: examples-index\n"
        "---\n"
        "\n"
        "## {{page-title}}\n"
        "\n"
        "This section lists all example instances defined in this Implementation Guide.\n"
        "\n"
        "{{index:children}}\n"
    )


def build_artifacts_index():
    return (
        "## {{page-title}}\n"
        "\n"
        "This section contains all the FHIR artifacts defined in this Implementation Guide.\n"
        "\n"
        "{{index:children}}\n"
    )


def write_toc(path, entries):
    """Write a Simplifier toc.yaml (list of {name, filename})."""
    lines = []
    for e in entries:
        lines.append(f"- name: {e['name']}")
        lines.append(f"  filename: {e['filename']}")
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")


# =============================================================================
# Generation
# =============================================================================

def managed_folder_names():
    names = {cfg["folder"] for cfg in ARTIFACT_TYPES.values()}
    names.add(LOGICAL_CONFIG["folder"])
    names.add(EXAMPLES_CONFIG["folder"])
    return names


def generate(resources_dir, artifacts_dir):
    resources_dir = Path(resources_dir)
    artifacts_dir = Path(artifacts_dir)

    if not resources_dir.is_dir():
        print(f"Error: resources directory not found: {resources_dir}")
        return False

    artifacts_dir.mkdir(parents=True, exist_ok=True)

    print("Artifacts generator")
    print("=" * 50)
    print(f"Resources : {resources_dir}")
    print(f"Artifacts : {artifacts_dir}")
    print()

    # --- Scan & classify -----------------------------------------------------
    groups = {}        # folder -> list[info]
    folder_cfg = {}    # folder -> config dict (display/order/render)
    type_in_folder = {}  # folder -> resourceType (typed folders only)

    files = sorted(resources_dir.glob("*.json"))
    print(f"Scanning {len(files)} JSON file(s)...")
    for f in files:
        info = parse_resource(f)
        if not info:
            continue
        folder, cfg = classify(info)
        groups.setdefault(folder, []).append(info)
        folder_cfg[folder] = cfg
        if cfg is not EXAMPLES_CONFIG:
            type_in_folder[folder] = info["resourceType"]
        print(f"  {info['resourceType']}/{info['id']} -> {folder}")
    print()

    # --- Clean slate: remove every managed folder, then rebuild --------------
    for name in managed_folder_names():
        target = artifacts_dir / name
        if target.exists():
            shutil.rmtree(target)

    # --- Generate each folder ------------------------------------------------
    for folder in sorted(groups):
        cfg = folder_cfg[folder]
        infos = groups[folder]
        folder_dir = artifacts_dir / folder
        folder_dir.mkdir(parents=True, exist_ok=True)

        is_example = cfg is EXAMPLES_CONFIG
        toc = [{"name": "Index", "filename": "index.page.md"}]

        for info in sorted(infos, key=lambda i: i["id"].lower()):
            if is_example:
                page_name = f"{info['stem']}.page.md"
                content = build_example_page(info)
            else:
                page_name = f"{info['id']}.page.md"
                content = build_conformance_page(info, cfg)
            (folder_dir / page_name).write_text(content, encoding="utf-8")
            toc.append({"name": info["id"], "filename": page_name})

        # index.page.md
        if is_example:
            index_content = build_examples_index()
        else:
            index_content = build_conformance_index(type_in_folder[folder])
        (folder_dir / "index.page.md").write_text(index_content, encoding="utf-8")

        write_toc(folder_dir / "toc.yaml", toc)
        print(f"  [{folder}] {len(infos)} page(s) + index + toc")

    # --- Artifacts root index + toc ------------------------------------------
    (artifacts_dir / "index.page.md").write_text(build_artifacts_index(), encoding="utf-8")

    root_toc = [{"name": "Index", "filename": "index.page.md"}]
    for folder in sorted(groups, key=lambda fl: (folder_cfg[fl]["order"], fl)):
        root_toc.append({"name": folder_cfg[folder]["display"], "filename": folder})
    write_toc(artifacts_dir / "toc.yaml", root_toc)

    print()
    print(f"Done. {len(groups)} folder(s) generated under {artifacts_dir}.")
    return True


def main():
    parser = argparse.ArgumentParser(
        description="Populate the Simplifier artifacts folder from fsh-generated/resources.",
        formatter_class=argparse.RawTextHelpFormatter,
    )
    parser.add_argument(
        "--resources-dir", default=DEFAULT_RESOURCES_DIR,
        help=f"Directory with compiled FHIR JSON resources.\n(default: '{DEFAULT_RESOURCES_DIR}')",
    )
    parser.add_argument(
        "--artifacts-dir", default=DEFAULT_ARTIFACTS_DIR,
        help=f"Artifacts folder to populate.\n(default: '{DEFAULT_ARTIFACTS_DIR}')",
    )
    args = parser.parse_args()

    # Resolve relative paths from the project root (parent of util/).
    project_root = Path(__file__).parent.parent
    resources_dir = project_root / args.resources_dir
    artifacts_dir = project_root / args.artifacts_dir

    ok = generate(resources_dir, artifacts_dir)
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
