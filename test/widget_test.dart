import 'package:dinaharan_portfolio/core/constants/app_images.dart';
import 'package:dinaharan_portfolio/core/data/projects.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every project has a unique slug', () {
    final slugs = projects.map((p) => p.slug).toSet();
    expect(slugs.length, projects.length);
  });

  test('every project has 3–4 screenshots with captions', () {
    for (final p in projects) {
      expect(p.images.length, inInclusiveRange(3, 4), reason: p.title);
      expect(p.imageCaptions.length, greaterThanOrEqualTo(p.images.length), reason: p.title);
    }
  });

  test('lookup by slug and next project wrap around', () {
    expect(projectBySlug('hallmark-caregiver')?.images, AppImages.hallmark);
    expect(projectBySlug('nope'), isNull);
    expect(nextProject(projects.last), projects.first);
  });
}
