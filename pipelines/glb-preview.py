"""3D mesh inspector & validator — AI Motion Studio (@GMIDave).

Inspects any GLB/GLTF/OBJ/STL/PLY file with trimesh and prints a clean JSON
report (vertices, faces, bounding box, watertightness) before rendering.

Usage:
    python3 pipelines/glb-preview.py renders/asset.glb
"""

import json
from pathlib import Path
import sys


def main() -> int:
    if len(sys.argv) < 2:
        print("Usage: python3 pipelines/glb-preview.py <mesh.glb|obj|stl|ply>", file=sys.stderr)
        return 1

    mesh_path = Path(sys.argv[1])
    if not mesh_path.exists():
        print(f"File not found: {mesh_path}", file=sys.stderr)
        return 1

    try:
        import trimesh
    except ImportError:
        print("trimesh not installed. Run: ./setup/install.sh 3d", file=sys.stderr)
        return 1

    loaded = trimesh.load(str(mesh_path))
    if isinstance(loaded, trimesh.Scene):
        geometries = list(loaded.geometry.values())
        vertices = sum(len(g.vertices) for g in geometries if hasattr(g, "vertices"))
        faces = sum(len(g.faces) for g in geometries if hasattr(g, "faces"))
        bounds = loaded.bounds.tolist() if loaded.bounds is not None else None
        extents = loaded.extents.tolist() if loaded.extents is not None else None
        report = {
            "file": str(mesh_path),
            "type": "Scene",
            "mesh_count": len(geometries),
            "vertices": int(vertices),
            "faces": int(faces),
            "bounds": bounds,
            "extents": extents,
        }
    else:
        report = {
            "file": str(mesh_path),
            "type": "Trimesh",
            "vertices": int(len(loaded.vertices)),
            "faces": int(len(loaded.faces)),
            "watertight": bool(loaded.is_watertight),
            "bounds": loaded.bounds.tolist(),
            "extents": loaded.extents.tolist(),
        }

    print(json.dumps(report, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
