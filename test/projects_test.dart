import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/asset/info.dart';

void main() {
  final scheducator = personalProjects[0];
  final denuSpend = personalProjects[1];
  final denuAnime = personalProjects[2];

  test('PRJ-1 the intro says two got new features and one was rebuilt', () {
    final source = File(
      'lib/sections/personal_section.dart',
    ).readAsStringSync();
    expect(source, contains('two got new features and one was rebuilt'));
  });

  test('PRJ-2 DenuSpend text covers what 1.8.0 does', () {
    for (final word in [
      'allowance',
      'Wallets',
      'credit cards',
      'subscriptions and installments',
      'last 6 months',
      'any dates',
      'offline',
      'email',
      'Google',
    ]) {
      expect(denuSpend.details, contains(word), reason: word);
    }
  });

  test('PRJ-3 DenuAnime text covers what 2.1.0 does', () {
    for (final word in ['email or Google', 'Recents', 'Profile', 'delete']) {
      expect(denuAnime.details, contains(word), reason: word);
    }
  });

  test('PRJ-4 spec-first and CI chips are on every project that has them', () {
    for (final project in personalProjects) {
      expect(
        project.gallerySkills,
        contains('SPEC-FIRST · CLAUDE CODE'),
        reason: project.title,
      );
    }
    expect(scheducator.gallerySkills, contains('GITHUB ACTIONS CI'));
    expect(denuSpend.gallerySkills, contains('GITHUB ACTIONS CI'));
    // DenuAnime has no GitHub Actions.
    expect(denuAnime.gallerySkills, isNot(contains('GITHUB ACTIONS CI')));
  });

  test('PRJ-5 Scheducator leads with the board and ends with login', () {
    expect(scheducator.images[0], contains('06-schedule-board'));
    expect(scheducator.images[1], contains('05-schedule-board-conflict'));
    expect(scheducator.images.last, contains('01-login'));
    expect(scheducator.images.toSet(), hasLength(16));
  });

  test('PRJ-8 DenuSpend leads with Budget; Home is not in the preview', () {
    expect(denuSpend.images.first, endsWith('denuspend/budget.png'));
    expect(
      denuSpend.images.take(3),
      isNot(contains('assets/personal/denuspend/home.png')),
    );
    expect(denuSpend.images.last, endsWith('demo.mp4'));
    expect(videoPosters[denuSpend.images.last], endsWith('budget.png'));
    expect(denuSpend.images.toSet(), hasLength(12));
  });

  test('PRJ-7 the footer year is not typed in', () {
    final source = File('lib/sections/footer_section.dart').readAsStringSync();
    expect(source, contains(r'© ${DateTime.now().year}'));
  });

  test('PRJ-7 link previews and the manifest say 3+ years', () {
    for (final path in ['web/index.html', 'web/manifest.json']) {
      final text = File(path).readAsStringSync();
      expect(text, contains('3+ years'), reason: path);
      expect(text, isNot(contains('3 years')), reason: path);
    }
  });
}
