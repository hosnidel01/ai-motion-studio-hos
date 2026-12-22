"""ManimCE starter scene — AI Motion Studio (@GMIDave).

Render locally:
    manim -pqh templates/manim/explainer.py StudioPipelineScene
"""

from manim import (
    BLUE_C,
    DOWN,
    FadeIn,
    GREY_B,
    LEFT,
    RIGHT,
    RoundedRectangle,
    Scene,
    Text,
    UP,
    VGroup,
    WHITE,
    Write,
    Arrow,
)


class StudioPipelineScene(Scene):
    def construct(self):
        self.camera.background_color = "#090b10"

        title = Text("AI Motion Studio", font_size=56, color=WHITE).to_edge(UP, buff=0.8)
        subtitle = Text("@GMIDave • Agentic Video Pipeline", font_size=26, color=GREY_B).next_to(
            title, DOWN, buff=0.25
        )
        self.play(Write(title), FadeIn(subtitle, shift=UP * 0.2))

        labels = ["Prompt", "Motion / 3D", "Captions & Audio", "FFmpeg Master"]
        boxes = VGroup(
            *[
                VGroup(
                    RoundedRectangle(corner_radius=0.2, width=2.7, height=1.2, color=BLUE_C),
                    Text(label, font_size=22, color=WHITE),
                )
                for label in labels
            ]
        ).arrange(RIGHT, buff=0.65).shift(DOWN * 0.4)

        arrows = VGroup(
            *[
                Arrow(boxes[i].get_right(), boxes[i + 1].get_left(), buff=0.1, color=GREY_B)
                for i in range(len(boxes) - 1)
            ]
        )

        for i, box in enumerate(boxes):
            self.play(FadeIn(box, shift=LEFT * 0.2), run_time=0.45)
            if i < len(arrows):
                self.play(FadeIn(arrows[i]), run_time=0.25)

        self.wait(1.5)
