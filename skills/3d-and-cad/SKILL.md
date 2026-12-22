---
name: 3d-and-cad
description: Build photorealistic 3D hero shots, interactive WebGL scenes, parametric CAD parts, and clean meshes using Blender MCP, Three.js, CadQuery, Manifold, Open3D, MeshLab, and trimesh.
---

# 3D & CAD Skill

## Tool Selection
- **Blender MCP** (`mcp/mcp-config.example.json`): Offline photorealistic studio lighting, Cycles/Eevee renders, camera flythroughs. Requires Blender 3.0+ with the addon active on port 9876.
- **Three.js** (`templates/threejs/index.html`): Real-time WebGL/WebGPU 3D shots, interactive turntables, and browser-rendered motion layers you can capture directly into HyperFrames.
- **model-viewer**: Embed interactive GLB/USDZ models on the web with zero boilerplate.
- **CadQuery / OpenSCAD / FreeCAD**: Parametric mechanical/hardware CAD. Prefer **CadQuery** (Apache-2.0, Python) for scripted builds.
- **Manifold**: Guaranteed-manifold 3D boolean operations (no broken normals or non-manifold edges).
- **trimesh / Open3D / MeshLab**: Inspect, repair, decimate, and convert GLB/OBJ/STL/PLY meshes.

## Workflow
1. For browser 3D hero shots, start from `templates/threejs/index.html`.
2. For parametric Python assets, start from `templates/cad-trimesh/generate_asset.py`.
3. Validate every exported mesh before rendering or web embedding:
   ```bash
   python3 pipelines/glb-preview.py renders/asset.glb
   ```
4. **License note:** Avoid **LYGIA** shaders in commercial projects past its 30-day trial unless you hold a Patron license.
