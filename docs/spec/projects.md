# Personal projects spec (prefix PRJ)
What the Personal Projects section says and shows about Scheducator, DenuSpend and DenuAnime, and the site-wide text that goes
stale with time. It must match each app's latest release.

| ID | Requirement | Why | Status | Proven by |
|---|---|---|---|---|
| PRJ-1 | The Personal Projects intro says two projects got new features and one was rebuilt with the spec-first Claude Code workflow. | DenuAnime got new features too, not only polish | done | `test/projects_test.dart` "PRJ-1 …" |
| PRJ-2 | DenuSpend's text covers allowances, wallets, credit cards, subscriptions and installments, budget ranges, offline saves, and email and Google sign-in. | It described a much smaller app | done | `test/projects_test.dart` "PRJ-2 …" |
| PRJ-3 | DenuAnime's text covers email and Google sign-in, Recents, and the Profile page with account deletion. | They shipped in 2.0.1 and 2.1.0 | done | `test/projects_test.dart` "PRJ-3 …" |
| PRJ-4 | Every project built with the spec-first workflow has the "SPEC-FIRST · CLAUDE CODE" chip, and one with GitHub Actions has the "GITHUB ACTIONS CI" chip. | The same kind of chips on each project | done | `test/projects_test.dart` "PRJ-4 …" |
| PRJ-5 | Scheducator's images start with the schedule board and its clash check, and end with login. | The card preview shows the first 3, so the main feature leads | done | `test/projects_test.dart` "PRJ-5 …" |
| PRJ-6 | DenuAnime's start, sign-in and filter screenshots match 2.1.0. | The old filter shot shows a chip the app no longer has | done | manual: the three images compared with DenuAnime's `docs/media` (commit 2731d05) |
| PRJ-7 | The footer shows the current year, and link previews say "3+ years" like the hero. | Both were out of date | done | `test/projects_test.dart` "PRJ-7 …" (2 tests) |
| PRJ-8 | DenuSpend's images start with Budget, and Home isn't in the card's 3-image preview. | Its Home shot says "Welcome back, ---" until it's retaken (R1) | done | `test/projects_test.dart` "PRJ-8 …" |
| PRJ-9 | In every gallery the close button stays in view while the details scroll, and never covers the text on desktop. | On phones it scrolled away, and there's no Escape key | done | manual: Chrome at 320, 375, 1099, 1100 and 1366, scrolled to the end, then closed with the button |
| PRJ-10 | The desktop gallery shows a scrollbar when its details don't fit. | Longer text pushed the thumbnails out of sight | done | manual: Chrome at 1366x768, DenuSpend gallery |
| PRJ-11 | The "IN ACTIVE USE" chip sits above the project's title, not on its images. | It covered the schedule board | done | manual: Chrome at 375 and 1366 |
