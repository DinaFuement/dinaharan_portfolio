import '../constants/app_icons.dart';
import '../constants/app_images.dart';
import '../constants/app_links.dart';
import '../constants/app_strings.dart';
import '../models/project.dart';

/// Projects shown on the site, in display order.
/// Text → AppStrings, icons → AppIcons, images → AppImages, URLs → AppLinks.
const List<Project> projects = [
  Project(
    slug: 'hallmark-caregiver',
    title: AppStrings.hallmarkTitle,
    type: AppStrings.hallmarkType,
    summary: AppStrings.hallmarkSummary,
    overview: AppStrings.hallmarkOverview,
    icon: AppIcons.hallmark,
    images: AppImages.hallmark,
    imageCaptions: AppStrings.hallmarkShots,
    tech: AppStrings.hallmarkTech,
    role: AppStrings.hallmarkRole,
    when: AppStrings.hallmarkWhen,
    platform: AppStrings.hallmarkPlatform,
    contributions: AppStrings.hallmarkDid,
    features: [
      ProjectFeature(AppStrings.hallmarkF1Title, AppStrings.hallmarkF1Body),
      ProjectFeature(AppStrings.hallmarkF2Title, AppStrings.hallmarkF2Body),
      ProjectFeature(AppStrings.hallmarkF3Title, AppStrings.hallmarkF3Body),
      ProjectFeature(AppStrings.hallmarkF4Title, AppStrings.hallmarkF4Body),
    ],
    playStore: AppLinks.hallmarkPlayStore,
    appStore: AppLinks.hallmarkAppStore,
    featured: true,
    live: true,
  ),
  Project(
    slug: 'gold-price-alert-agent',
    title: AppStrings.goldTitle,
    type: AppStrings.goldType,
    summary: AppStrings.goldSummary,
    overview: AppStrings.goldOverview,
    icon: AppIcons.goldAgent,
    images: AppImages.goldAgent,
    imageCaptions: AppStrings.goldShots,
    // imageAspect: 16 / 10,
    tech: AppStrings.goldTech,
    role: AppStrings.goldRole,
    when: AppStrings.goldWhen,
    platform: AppStrings.goldPlatform,
    contributions: AppStrings.goldDid,
    repo: AppLinks.goldAgentRepo,
    demoImages: false,
    features: [
      ProjectFeature(AppStrings.goldFeat1Title, AppStrings.goldFeat1Body),
      ProjectFeature(AppStrings.goldFeat2Title, AppStrings.goldFeat2Body),
      ProjectFeature(AppStrings.goldFeat3Title, AppStrings.goldFeat3Body),
      ProjectFeature(AppStrings.goldFeat4Title, AppStrings.goldFeat4Body),
      ProjectFeature(AppStrings.goldFeat5Title, AppStrings.goldFeat5Body),
      ProjectFeature(AppStrings.goldFeat6Title, AppStrings.goldFeat6Body),
      ProjectFeature(AppStrings.goldFeat7Title, AppStrings.goldFeat7Body),
      ProjectFeature(AppStrings.goldFeat8Title, AppStrings.goldFeat8Body),
    ],
  ),
  Project(
    slug: 'shopledger',
    title: AppStrings.shopTitle,
    type: AppStrings.shopType,
    summary: AppStrings.shopSummary,
    overview: AppStrings.shopOverview,
    icon: AppIcons.shopLedger,
    images: AppImages.shopLedger,
    imageCaptions: AppStrings.shopShots,
    tech: AppStrings.shopTech,
    role: AppStrings.shopRole,
    when: AppStrings.shopWhen,
    platform: AppStrings.shopPlatform,
    contributions: AppStrings.shopDid,
    repo: AppLinks.shopLedgerRepo,
  ),
  Project(
    slug: 'inflow-care',
    title: AppStrings.inflowTitle,
    type: AppStrings.inflowType,
    summary: AppStrings.inflowSummary,
    overview: AppStrings.inflowOverview,
    icon: AppIcons.inflowCare,
    images: AppImages.inflowCare,
    imageCaptions: AppStrings.inflowShots,
    imageAspect: 16 / 10,
    tech: AppStrings.inflowTech,
    when: AppStrings.inflowWhen,
    platform: AppStrings.inflowPlatform,
    demoImages: false,
  ),
  Project(
    slug: 'storagemaster',
    title: AppStrings.storageTitle,
    type: AppStrings.storageType,
    summary: AppStrings.storageSummary,
    overview: AppStrings.storageOverview,
    icon: AppIcons.storageMaster,
    images: AppImages.storageMaster,
    imageCaptions: AppStrings.genericShots,
    tech: AppStrings.flutterTech,
    role: AppStrings.gowebezRole,
    when: AppStrings.gowebezWhen,
    platform: AppStrings.mobilePlatform,
  ),
  Project(
    slug: 'medrxez',
    title: AppStrings.medrxezTitle,
    type: AppStrings.medrxezType,
    summary: AppStrings.medrxezSummary,
    overview: AppStrings.medrxezOverview,
    icon: AppIcons.medrxez,
    images: AppImages.medrxez,
    imageCaptions: AppStrings.genericShots,
    tech: AppStrings.flutterTech,
    role: AppStrings.gowebezRole,
    when: AppStrings.gowebezWhen,
    platform: AppStrings.mobilePlatform,
  ),
  Project(
    slug: 'mercu-hr',
    title: AppStrings.mercuTitle,
    type: AppStrings.mercuType,
    summary: AppStrings.mercuSummary,
    overview: AppStrings.mercuOverview,
    icon: AppIcons.mercuHr,
    images: AppImages.mercuHr,
    imageCaptions: AppStrings.genericShots,
    tech: AppStrings.flutterTech,
    role: AppStrings.gowebezRole,
    when: AppStrings.gowebezWhen,
    platform: AppStrings.mobilePlatform,
  ),
  Project(
    slug: 'study-hub',
    title: AppStrings.studyTitle,
    type: AppStrings.studyType,
    summary: AppStrings.studySummary,
    overview: AppStrings.studyOverview,
    icon: AppIcons.studyHub,
    images: AppImages.studyHub,
    imageCaptions: AppStrings.genericShots,
    tech: AppStrings.flutterTech,
    role: AppStrings.gowebezRole,
    when: AppStrings.gowebezWhen,
    platform: AppStrings.mobilePlatform,
  ),
];

Project? projectBySlug(String slug) {
  for (final p in projects) {
    if (p.slug == slug) return p;
  }
  return null;
}

Project nextProject(Project current) {
  final i = projects.indexOf(current);
  return projects[(i + 1) % projects.length];
}
