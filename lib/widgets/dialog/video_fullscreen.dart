import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

/// Opens a gallery video in the browser's own fullscreen player.
///
/// video_player has no fullscreen of its own, but on web each video is a
/// plain HTML `<video>` element, and browsers can show that fullscreen. It is
/// the same element that is already playing, so nothing reloads or restarts.
///
/// - Desktop and Android: the Fullscreen API. The browser's own controls are
///   turned on while fullscreen (pause, seek, sound) and off again after.
///   Wide videos also turn an Android phone to landscape.
/// - iPhone: Safari has no Fullscreen API for elements, but videos have
///   `webkitEnterFullscreen`, which opens Apple's native player.
///
/// Must be called straight from a tap or click: browsers only allow
/// fullscreen in response to the user.
void enterVideoFullscreen(String asset) {
  final video = _findVideo(asset);
  if (video == null) return;

  if (video.has('requestFullscreen')) {
    video.controls = true;
    _restoreOnExit(video);
    video.requestFullscreen().toDart.then((_) {
      if (video.videoWidth > video.videoHeight) _lockLandscape();
    }, onError: (Object _) => video.controls = false);
  } else if (video.has('webkitEnterFullscreen')) {
    video.callMethod('webkitEnterFullscreen'.toJS);
  }
}

/// video_player_web gives no handle on its `<video>` element, so find it by
/// its source, which ends with the asset path.
web.HTMLVideoElement? _findVideo(String asset) {
  final videos = web.document.querySelectorAll('video');
  for (var i = 0; i < videos.length; i++) {
    final node = videos.item(i);
    if (node == null) continue;
    final video = node as web.HTMLVideoElement;
    if (Uri.decodeFull(video.currentSrc).endsWith(asset)) return video;
  }
  return null;
}

/// Once fullscreen ends (Esc, back, or the browser's exit button), hide the
/// browser controls again so only the gallery's own controls show, and let
/// the phone rotate freely.
void _restoreOnExit(web.HTMLVideoElement video) {
  late final JSFunction listener;
  listener = ((web.Event _) {
    if (web.document.fullscreenElement != null) return;
    video.controls = false;
    try {
      web.window.screen.orientation.unlock();
    } catch (_) {}
    web.document.removeEventListener('fullscreenchange', listener);
  }).toJS;
  web.document.addEventListener('fullscreenchange', listener);
}

/// Only phones allow this, and only while fullscreen; elsewhere the browser
/// refuses, which is fine.
void _lockLandscape() {
  try {
    web.window.screen.orientation
        .lock('landscape')
        .toDart
        .catchError((Object _) => null);
  } catch (_) {}
}
