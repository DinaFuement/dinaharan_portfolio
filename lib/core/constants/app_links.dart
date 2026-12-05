/// Every external URL, in one place.
abstract final class AppLinks {
  static const email = 'fuementdina@gmail.com';
  static const phone = '+91 95789 13557';
  static const phoneRaw = '+919578913557';

  static const mailto = 'mailto:$email';
  static const tel = 'tel:$phoneRaw';
  static const whatsapp = 'https://wa.me/919578913557';
  static const linkedin = 'https://www.linkedin.com/in/dinaharan-fuement';
  static const github = 'https://github.com/DinaFuement';

  /// Drop your PDF at web/resume.pdf — it is served from here.
  static const resume = '/resume.pdf';

  /// Your live site, e.g. 'https://dinaharan-portfolio.vercel.app' (no trailing /).
  /// Used by the mobile app to open the resume. Fill in after publishing.
  static const String? siteUrl = null;

  /// Serverless function that stores + forwards contact messages.
  static const contactApiPath = '/api/contact';

  // Project links (null = button hidden)
  static const hallmarkPlayStore =
      'https://play.google.com/store/apps/details?id=com.hallmark.live';
  static const String hallmarkAppStore =
      'https://apps.apple.com/us/app/hallmarkxl/id6744560614';
  static const String goldAgentRepo = 'https://github.com/DinaFuement/Gold';
  static const String? shopLedgerRepo = null;
}
