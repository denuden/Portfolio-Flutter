import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/asset/info.dart';
import 'package:portfolio/widgets/nav_bar.dart';

/// Pixel width of a WebP file, read from its header (lossy, lossless or
/// extended). Returns null when the file isn't a WebP.
int? _webpWidth(Uint8List b) {
  String tag(int at) => String.fromCharCodes(b.sublist(at, at + 4));
  if (b.length < 30 || tag(0) != 'RIFF' || tag(8) != 'WEBP') return null;
  switch (tag(12)) {
    case 'VP8 ':
      return (b[26] | (b[27] << 8)) & 0x3FFF;
    case 'VP8L':
      return 1 + (b[21] | ((b[22] & 0x3F) << 8));
    case 'VP8X':
      return 1 + (b[24] | (b[25] << 8) | (b[26] << 16));
  }
  return null;
}

void main() {
  test('AIW-1 AI Workflow nav link sits after Notable and before Web', () {
    expect(linkList, [
      'About',
      'Work',
      'Projects',
      'Notable',
      'AI Workflow',
      'Web',
      'Skills',
    ]);
  });

  test('AIW-2 details list the parts of the plugin', () {
    final titles = aiWorkflowParts.map((p) => p.title).toList();
    expect(titles, [
      'spec-first skill',
      'Flowboard',
      'Reviewer agents',
      'Tester agents',
      'Stack skills',
    ]);
    final reviewers = aiWorkflowParts[2].text;
    expect(reviewers, contains('only read'));
    final testers = aiWorkflowParts[3].text;
    expect(testers, contains('only when I ask'));
  });

  test('AIW-11 stack skills are listed and I pick what gets fixed', () {
    expect(aiWorkflowParts.last.title, 'Stack skills');
    for (final word in [
      'Compose',
      'Flutter',
      'Firebase',
      'release',
      'content check',
    ]) {
      expect(aiWorkflowParts.last.text, contains(word), reason: word);
    }
    expect(aiWorkflowSteps[3].text, contains('Fix or Skip'));
  });

  test('AIW-3 checkpoints come in order, each one decided by me', () {
    expect(aiWorkflowSteps.map((s) => s.title).toList(), [
      'Plan',
      'Code',
      'Result',
      'Checks',
      'PR & CI',
    ]);
    expect(aiWorkflowSteps.map((s) => s.number).toList(), [
      '01',
      '02',
      '03',
      '04',
      '05',
    ]);
  });

  test('AIW-4 gallery opens on the plan and questions', () {
    expect(aiWorkflowImages, isNotEmpty);
    expect(aiWorkflowImages.first, contains('plan'));
  });

  test('AIW-6 screenshots are WebP, at most 1600px wide', () {
    for (final asset in aiWorkflowImages) {
      expect(asset, endsWith('.webp'), reason: asset);
      final width = _webpWidth(File(asset).readAsBytesSync());
      expect(width, isNotNull, reason: '$asset is not a WebP file');
      expect(width, lessThanOrEqualTo(1600), reason: asset);
    }
  });

  test(
    'AIW-8 intro dates the plugin to December 2026 and covers every AI-coded task',
    () {
      expect(aiWorkflowEyebrow, contains('DECEMBER 2026'));
      expect(aiWorkflowIntro, contains('I pictured'));
      expect(aiWorkflowIntro, contains('In December 2026 I built'));
      expect(aiWorkflowIntro, contains('with Claude Code'));
      expect(aiWorkflowIntro, contains('every AI-coded task'));
    },
  );
}
