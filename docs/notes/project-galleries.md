# Project galleries (how it works)

- **When an app ships a release, update its entry in `personalProjects`** (`lib/asset/info.dart`): summary, details, chips and screenshots. `test/projects_test.dart` checks the claims, so change it too.
- **The first 3 images are the card's preview**, in order, and the gallery opens on the first. A video goes last, so it only downloads when someone reaches it.
- **DenuSpend leads with Budget, not Home**: the Home shot and the first seconds of `demo.mp4` say "Welcome back, ---" (no name on that account). Its `videoPosters` entry is the Budget shot for the same reason. After a retake with a name set, Home can lead again.
- **Shrink phone screenshots before adding them**: `pngquant --quality=70-95 --strip` takes DenuAnime's from about 900 KB to under 300 KB.
- **The close button is outside the scroll view** (`_closeButton` in `gallery_dialog.dart`), in both layouts. On desktop the 56px it needs is padding around the scroll view, so text never slides under it.
- **Desktop details have their own `Scrollbar`** with `thumbVisibility`, and the automatic one is turned off with `ScrollConfiguration`, or there would be two.
