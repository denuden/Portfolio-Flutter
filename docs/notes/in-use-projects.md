# In-use projects and "See the rebuild" (how it works)

- **`isInUse` on a project** (`lib/asset/info.dart`) turns its `PersonalProjectsCard` green: an "IN ACTIVE USE" chip at the top-left of the image strip and an `AppColors.inUseColor` border. One accent colour for "in use": `inUseColor` (chip, border) and its light tint `inUseRebuildColor` (the Capstone callout).
- **Card borders live in `foregroundDecoration`**, on the project card and the Capstone card. With the border in `decoration` plus `Clip.antiAlias`, the child is clipped to the outer edge and painted over the border, so the image strip hid it.
- **"See the rebuild" scrolls to the in-use card**: `HomePage` owns `_rebuildKey`, passes it to `PersonalSection` (put on the **first** project with `isInUse`, since a GlobalKey can be used only once) and `_scrollToRebuild` to `CapstoneSection.onSeeRebuild`. `_scrollToRebuild` highlights "Projects" (index 2) and sets `_isScrollingToLink` so the scroll spy doesn't flick through sections on the way.
- **No in-use project = the button does nothing** (`_scrollTo` returns when the key has no context). Keep the Capstone callout only while a project has `isInUse`.
- **The theme shrinks `TextButton`s to zero padding/size**; the "See the rebuild" button sets `minimumSize: 48x48` itself for a usable tap target.
- **Scheducator is not public**: no download button or Releases link on its card.
