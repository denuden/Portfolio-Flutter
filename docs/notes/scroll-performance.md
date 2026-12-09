# Scroll performance (how it works)

- **Each home section sits in its own `RepaintBoundary`** (`HomePage.build`). The page is one `SingleChildScrollView` + `Column`; without the boundaries every scroll frame re-paints the whole page. With them, scrolling only moves already-painted layers, and a hover repaint stays inside its section.
- **Scroll spy reads cached section tops** (`_HomePageState._updateSelectedLinkFromScroll`, `_measureSectionTops`). Tops are measured inside the Column (`_contentKey`) and re-measured only when `maxScrollExtent` or `viewportDimension` changes (resize, "Show more work", images loading). The active section is the last one whose top is above `pixels + 30% of the viewport`; at the very bottom it is the last link.
- **Images decode near display size with `cacheWidth`**: Personal card thumbnails at `140 * DPR`, the Capstone preview at `800 * DPR` (its frame is up to ~770px wide in the single-column layout). The source PNGs are 1000–1860px wide.
- **Gotcha: `cacheWidth` also changes the image's natural size.** Inside a `Stack` (loose constraints) the image then draws at the decoded size, so at browser zoom < 100% it leaves a gap in its frame. Both images set `width: double.infinity` so they always fill.
- **Hero shadows are cached**: the phone mockup (`HeroSection`, blur 60) and `TechPill` each have a `RepaintBoundary`.
- **The Capstone image has no inner `ClipRRect`**; the outer `Container` (`Clip.antiAlias`, radius 10) already rounds it.
- **Deploy uses wasm**: Vercel's build command (set in the Vercel dashboard, not in the repo) is `flutter build web --wasm --release`. It includes a dart2js/CanvasKit fallback for browsers without WasmGC.
- **Still a small bump in the Personal section** (24 screenshots). Next step if needed: ship pre-resized thumbnail files.
