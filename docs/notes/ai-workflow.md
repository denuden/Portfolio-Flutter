# AI Workflow section (how it works)

- **Two AI stories, kept apart**: the Work section's dark panel (`aiSteps`) is the work team's flow since September 2026. The AI Workflow section (`lib/sections/ai_workflow_section.dart`, data `aiWorkflow*` in `lib/asset/info.dart`) is my own Claude Code plugin (spec-first + Flowboard, December 2026). Don't merge their wording.
- **Nav has 7 links** (`linkList` in `nav_bar.dart`); `HomePage._sectionKeys` follows its order, AI Workflow is index 4. Anything that scrolls by index (hero → 1, "See the rebuild" → 2, Personal's "How that workflow runs" → 4) must move with it.
- **Why the profile isn't Flexible on desktop** (`NavBar._profile`): two Flexibles split the free space in half, so 7 links got ~450px and Skills slid under Contact. On desktop the profile is its own width and the links get the rest; on mobile it stays Flexible so the name can shrink. The drawer takes over below `AppLayout.navBreakpoint` (1000).
- **Card stacks below 1000px**, not only on mobile: side by side, the 16:10 screenshot left ~120px of empty gradient next to the taller parts list.
- **Checkpoints: 5 across from 1100px, 3 + 2 below, 1 on mobile.** Empty `Expanded` cells keep a short last row the same width.
- **Screenshot is an `InkWell` inside `Semantics`** for keyboard focus and a screen-reader label; the "View gallery" pill only shows on hover.
- **Gallery images are this change's own Flowboard** (`assets/personal/ai-workflow/`), captured with headless Chrome at each step and saved with `cwebp -q 82`. Before publishing one, look for private notes typed into the board (the plan's Q3 box and a checks note were cleared in the capture), tokens, paths or emails.
- **Its repo is private**: no `codeUrl`, so the gallery has no Code button.
