import 'package:flutter/widgets.dart';

class ProjectFeature {
  const ProjectFeature(this.title, this.body);
  final String title;
  final String body;
}

class Project {
  const Project({
    required this.slug,
    required this.title,
    required this.type,
    required this.summary,
    required this.overview,
    required this.icon,
    required this.images,
    required this.imageCaptions,
    required this.tech,
    this.role,
    this.when,
    this.platform,
    this.contributions = const [],
    this.features = const [],
    this.imageAspect = 9 / 16,
    this.playStore,
    this.appStore,
    this.repo,
    this.featured = false,
    this.live = false,
    this.demoImages = true,
  });

  /// URL segment: /projects/slug
  final String slug;
  final String title;
  final String type;
  final String summary;
  final String overview;
  final IconData icon;

  /// Asset paths (3–4 screenshots).
  final List<String> images;
  final List<String> imageCaptions;

  /// Width / height of the screenshot frame. 9/16 for phones, 16/10 for web.
  final double imageAspect;

  final List<String> tech;
  final String? role;
  final String? when;
  final String? platform;
  final List<String> contributions;
  final List<ProjectFeature> features;

  final String? playStore;
  final String? appStore;
  final String? repo;

  final bool featured;
  final bool live;

  /// Set to false once you replace the placeholder screenshots.
  final bool demoImages;

  bool get isLandscape => imageAspect > 1;
}
