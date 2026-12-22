import React from "react";
import { Composition } from "remotion";
import { StudioIntro } from "./StudioIntro";

export const RemotionRoot: React.FC = () => {
  return (
    <Composition
      id="StudioIntro"
      component={StudioIntro}
      durationInFrames={300}
      fps={60}
      width={1920}
      height={1080}
    />
  );
};
