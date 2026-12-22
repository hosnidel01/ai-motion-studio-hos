import React from "react";
import { AbsoluteFill, interpolate, spring, useCurrentFrame, useVideoConfig } from "remotion";

export const StudioIntro: React.FC = () => {
  const frame = useCurrentFrame();
  const { fps } = useVideoConfig();
  const reveal = spring({ frame, fps, config: { damping: 16, stiffness: 110 } });
  const translateY = interpolate(reveal, [0, 1], [48, 0]);

  return (
    <AbsoluteFill
      style={{
        background: "linear-gradient(135deg, #090b10 0%, #111827 60%, #0b1324 100%)",
        justifyContent: "center",
        padding: 120,
        fontFamily: "Inter, system-ui, sans-serif",
        color: "#f8fafc",
      }}
    >
      <div style={{ opacity: reveal, transform: "translateY(" + translateY + "px)" }}>
        <div style={{ color: "#38bdf8", fontSize: 26, fontWeight: 700, letterSpacing: "0.12em" }}>
          @GMIDAVE • AI MOTION STUDIO
        </div>
        <h1 style={{ fontSize: 104, fontWeight: 800, margin: "24px 0 20px", lineHeight: 1.05 }}>
          Programmatic 60fps Video.
        </h1>
        <p style={{ fontSize: 34, color: "#94a3b8", maxWidth: 960 }}>
          Starter Remotion composition ready for data-driven graphics and batch rendering.
        </p>
      </div>
    </AbsoluteFill>
  );
};
