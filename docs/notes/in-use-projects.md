# In-use projects and "See the rebuild" (how it works)

- **`isInUse` on a project** (`lib/asset/info.dart`) turns its `PersonalProjectsCard` green: an "IN ACTIVE USE" chip above the title (not on the images, where it hid the schedule board) and an `AppColors.inUseColor` border. One accent colour for "in use": `inUseColor` (chip, border) and its light tint `inUseRebuildColor` (the Capstone callout).
- **Card borders live in `foregroundDecoration`**, on the project card and the Capstone card. With the border in `decoration` plus `Clip.antiAlias`, the child is clipped to the outer edge and painted over the border, so the image strip hid it.
- **"See the rebuild" scrolls to the in-use card**: `HomePage` owns `_rebuildKey`, passes it to `PersonalSection` (put on the **first** project with `isInUse`, since a GlobalKey can be used only once) and `_scrollToRebuild` to `CapstoneSection.onSeeRebuild`. `_scrollToRebuild` highlights "Projects" (index 2) and sets `_isScrollingToLink` so the scroll spy doesn't flick through sections on the way.
- **No in-use project = the button does nothing** (`_scrollTo` returns when the key has no context). Keep the Capstone callout only while a project has `isInUse`.
- **The theme shrinks `TextButton`s to zero padding/size**; the "See the rebuild" button sets `minimumSize: 48x48` itself for a usable tap target.
- **Scheducator is not public**: no download button or Releases link on its card.
- **No code link either**: its repo is private, so `codeUrl: null`. A null `codeUrl` hides the card's "Code" button (`onClickViewCode` is nullable) and the gallery's.
- **Its screenshots are WebP, 1600px wide** (`assets/personal/scheducator/*.webp`, about 1 MB for all 16). Desktop captures straight from a Retina Mac are 2940px and about 10 MB, and the gallery loads every thumbnail at once, so shrink new ones the same way (`cwebp -q 82 -resize 1600 0`). The first 3 in `images` are the card preview, so the schedule board and its clash check lead.
