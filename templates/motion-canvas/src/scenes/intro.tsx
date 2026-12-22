import { makeScene2D, Rect, Txt } from "@motion-canvas/2d";
import { all, createRef, waitFor } from "@motion-canvas/core";

export default makeScene2D(function* (view) {
  view.fill("#090b10");

  const card = createRef<Rect>();
  const label = createRef<Txt>();

  view.add(
    <Rect ref={card} width={0} height={220} radius={28} fill="#111827" stroke="#38bdf8" lineWidth={4}>
      <Txt ref={label} text="AI Motion Studio • @GMIDave" fill="#f8fafc" fontSize={52} fontWeight={700} opacity={0} />
    </Rect>
  );

  yield* card().width(1100, 0.7);
  yield* all(label().opacity(1, 0.5), card().scale(1.03, 0.5));
  yield* waitFor(1.2);
});
