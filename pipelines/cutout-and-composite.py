"""Subject cutout & background composite — AI Motion Studio (@GMIDave).

Uses rembg + Pillow to cut out a subject image and composite it onto a
background image (or transparent PNG if no background is provided).

Usage:
    python3 pipelines/cutout-and-composite.py subject.png output.png [background.png]
"""

from pathlib import Path
import sys


def main() -> int:
    if len(sys.argv) < 3:
        print("Usage: python3 pipelines/cutout-and-composite.py <subject> <output.png> [background]", file=sys.stderr)
        return 1

    subject_path = Path(sys.argv[1])
    output_path = Path(sys.argv[2])
    bg_path = Path(sys.argv[3]) if len(sys.argv) > 3 else None

    try:
        from PIL import Image
        from rembg import remove
    except ImportError as exc:
        print(f"Missing dependency ({exc}). Run: ./setup/install.sh ai-video", file=sys.stderr)
        return 1

    fg = remove(Image.open(subject_path).convert("RGBA"))
    output_path.parent.mkdir(parents=True, exist_ok=True)

    if bg_path is None:
        fg.save(output_path)
        print(f"Saved transparent cutout -> {output_path}")
        return 0

    bg = Image.open(bg_path).convert("RGBA")
    fg_resized = fg.copy()
    fg_resized.thumbnail(bg.size, Image.Resampling.LANCZOS)
    x = (bg.width - fg_resized.width) // 2
    y = bg.height - fg_resized.height
    bg.alpha_composite(fg_resized, dest=(x, y))
    bg.save(output_path)
    print(f"Saved composite -> {output_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
