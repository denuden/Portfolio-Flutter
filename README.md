# Portfolio

My portfolio site, built with Flutter for the web: my work as an Android developer, my personal projects, and how I build with Claude Code.

**[Visit the site](https://denuden.vercel.app)**

## What's in it
- Work highlights and the apps I've helped build, described without client names
- Personal projects with screenshot and video galleries
- My AI workflow: a spec-first Claude Code plugin with its own Flowboard
- My college capstone, skills and contact links

It adapts from phone browsers to desktop.

## Tech stack
- **Flutter** and **Dart** for the web
- **google_fonts**, **flutter_svg**, **video_player**, **url_launcher**
- Deployed by **Vercel** when a pull request is merged

## Run it
```
flutter pub get
flutter run -d chrome
```

Most of the text lives in `lib/asset/info.dart`. Specs are in `docs/spec/`, and notes on how things work are in `docs/notes/`.
