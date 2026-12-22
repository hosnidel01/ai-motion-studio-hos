"""Parametric 3D asset generator — AI Motion Studio (@GMIDave).

Uses CadQuery if installed; falls back cleanly to trimesh so you can generate
a watertight GLB/STL hero asset on any CPU machine.

Usage:
    python3 templates/cad-trimesh/generate_asset.py renders/hero_token.glb
"""

from pathlib import Path
import sys


def generate_with_cadquery(output_path: Path) -> None:
    import cadquery as cq

    part = (
        cq.Workplane("XY")
        .circle(24.0)
        .extrude(6.0)
        .faces(">Z")
        .workplane()
        .circle(16.0)
        .cutBlind(-2.0)
        .edges()
        .fillet(0.8)
    )
    stl_path = output_path.with_suffix(".stl")
    cq.exporters.export(part, str(stl_path))
    print(f"Exported CadQuery STL -> {stl_path}")


def generate_with_trimesh(output_path: Path) -> None:
    import trimesh

    outer = trimesh.creation.cylinder(radius=24.0, height=6.0, sections=64)
    inner = trimesh.creation.torus(major_radius=18.0, minor_radius=2.2, major_sections=64, minor_sections=24)
    inner.apply_translation([0.0, 0.0, 3.0])
    combined = trimesh.util.concatenate([outer, inner])
    combined.export(str(output_path))
    print(f"Exported trimesh asset -> {output_path} (faces={len(combined.faces)})")


def main() -> int:
    out = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("renders/hero_token.glb")
    out.parent.mkdir(parents=True, exist_ok=True)
    try:
        generate_with_cadquery(out)
        return 0
    except ImportError:
        pass
    try:
        generate_with_trimesh(out)
        return 0
    except ImportError:
        print("Install either 'cadquery' or 'trimesh' first (e.g. ./setup/install.sh 3d).", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
