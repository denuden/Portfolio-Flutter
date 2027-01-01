# AI workflow spec (prefix AIW)
Shows my personal Claude Code plugin (the spec-first skill, the Flowboard, the reviewer and tester agents) in the portfolio,
apart from the work team's AI flow that the Work section already shows.

| ID | Requirement | Why | Status | Proven by |
|---|---|---|---|---|
| AIW-1 | The page has its own "My AI Workflow: Spec-first + Flowboard" section, after Notable and before Web, with an "AI Workflow" nav link that scrolls to it and is highlighted while it's read. | It's named in passing but never shown (Q1: own section) | done | `test/ai_workflow_test.dart` "AIW-1 …" + manual: flutter-tester clicked the link and followed the scroll spy at 1440 |
| AIW-2 | Its details say what the plugin holds: the spec-first skill, the Flowboard, code and UI reviewer agents that only read code, and tester agents that run the app only when I ask. | Says what I built, not only that I use Claude | done | `test/ai_workflow_test.dart` "AIW-2 …" |
| AIW-3 | Its details walk through the checkpoints: plan and questions, coding with live progress, result, checks, then a signed PR and CI, with me deciding at each one. | The human-in-the-loop part is the point | done | `test/ai_workflow_test.dart` "AIW-3 …" |
| AIW-4 | Opening it shows a gallery of this change's own Flowboard screenshots, the plan and questions first. | A page you can see beats a description (Q2) | done | `test/ai_workflow_test.dart` "AIW-4 …" + manual: flutter-tester opened it from the image and the button |
| AIW-5 | It has no Code button, because the plugin repo is private. | No dead or private links | done | manual: flutter-tester, gallery has no Code button (no `codeUrl` passed) |
| AIW-6 | Its screenshots are WebP, at most 1600px wide. | Same weight budget as the other galleries | done | `test/ai_workflow_test.dart` "AIW-6 …" |
| AIW-7 | The Work section's team AI panel keeps describing the team's flow, and no text says the two are the same. | They are different things | done | manual: `work_section.dart` untouched; flutter-tester saw the panel unchanged |
| AIW-8 | The section says I pictured this workflow and built it with Claude Code in December 2026, and that every AI-coded task of mine goes through it. | The user's message (Q3, Q4) | done | `test/ai_workflow_test.dart` "AIW-8 …" |
| AIW-9 | The Personal Projects intro ends with a short pointer that scrolls to the AI Workflow section. | Q5 | done | manual: flutter-tester clicked "How that workflow runs" |
| AIW-10 | The desktop nav bar shows all seven links without scrolling; narrower windows use the drawer, which lists the new link too. | A 7th link must not crowd or hide | done | manual: screenshots at 1000 and 1440 after the nav fix; flutter-tester checked the drawer below 1000 |
| AIW-11 | The parts also list the stack skills (Compose, Flutter, Firebase, releases, content check), and the Checks step says I pick Fix or Skip for each finding. | Both exist in the plugin and weren't mentioned | done | `test/ai_workflow_test.dart` "AIW-11 …" |
