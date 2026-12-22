---
name: motion-graphics
description: Build deterministic 60fps motion graphics, launch films, kinetic typography, UI demos, and animated explainers using HyperFrames, Remotion, Manim, Motion Canvas, or MoviePy.
---

# Motion Graphics Skill

## Tool Selection
- **HyperFrames** (default): HTML/CSS/JS -> deterministic MP4. Fastest for launch films, kinetic type, UI showcases, and agent-driven edits. Install upstream skills via `npx hyperframes skills update`.
- **Remotion**: Best when you already have React components or need data-driven batch rendering. (Note: free for individuals & <=3-person orgs.)
- **Manim (CE)**: Best for math equations, animated charts, geometry proofs, and 3Blue1Brown-style explainers.
- **Motion Canvas**: Best for procedural vector diagrams synced to voiceover with a live timeline preview.
- **MoviePy**: Best for quick Python compositing, text overlays, and scripted concatenation.

## Workflow
1. Pick the right starter from `templates/hyperframes/`, `templates/remotion/`, `templates/manim/`, or `templates/motion-canvas/`.
2. Design at **1920x1080 (16:9)** or **1080x1920 (9:16)** at **30fps or 60fps**. Keep safe margins (>= 80px) so X/Reels UI overlays don't clip titles.
3. Always use explicit easing curves (`cubic-bezier(0.22, 1, 0.36, 1)` or spring physics), strong typographic hierarchy, and clean dark/high-contrast studio lighting.
4. Render to `renders/`, then master with:
   ```bash
   ./pipelines/render-and-master.sh renders/raw.mp4 renders/final.mp4
   ```
