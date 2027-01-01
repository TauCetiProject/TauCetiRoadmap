#!/usr/bin/env python3
"""Remove Lake module outputs whose roadmap source is absent from this checkout."""

from pathlib import Path


def prune(workspace: Path) -> int:
    build = workspace / ".lake/build"
    # Lake's module outputs are named after their source path, plus a facet
    # extension and, for hashed outputs, a .hash sidecar.
    layouts = {
        "lib/lean": ("ir.trace", "olean.private", "olean.server", "olean", "ilean", "ir.sig", "ir", "trace"),
        "ir": ("setup.json", "irsetup.json", "c.o.export", "c.o.noexport", "c", "bc.o", "bc", "ltar"),
    }
    removed = 0
    for directory, extensions in layouts.items():
        root = build / directory
        for artifact in root.rglob("*"):
            if not artifact.is_file():
                continue
            relative = artifact.relative_to(root)
            name = relative.name.removesuffix(".hash")
            for extension in extensions:
                suffix = "." + extension
                if name != suffix and name.endswith(suffix):
                    module = relative.with_name(name.removesuffix(suffix))
                    if module.parts[0] in {"TauCetiRoadmap", "Completed"}:
                        source = module.with_name(module.name + ".lean")
                        if not (workspace / source).is_file():
                            artifact.unlink()
                            removed += 1
                    break
    return removed


if __name__ == "__main__":
    print(f"- Pruned {prune(Path.cwd())} orphaned roadmap build files.")
