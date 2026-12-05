/// Every image asset path, in one place.
///
/// The project screenshots that ship with this repo are DEMO placeholders.
/// Replace each file with a real screenshot using the same file name
/// (any size works; they are shown with BoxFit.contain so nothing gets cropped).
/// Recommended: phone screenshots 1080×1920 (9:16), web screenshots 1600×1000.
abstract final class AppImages {
  static const _p = 'assets/images/projects';

  /// DF monogram logo (same as the app icon).
  static const logo = 'assets/images/logo.png';

  /// Your photo. Set to a path like 'assets/images/profile.jpg' once added.
  static const String? profile = null;

  static const hallmark = [
    '$_p/hallmark/1.png',
    '$_p/hallmark/2.png',
    '$_p/hallmark/3.png',
    '$_p/hallmark/4.png',
  ];

   static const goldAgent = [
    '$_p/gold_agent/morning1_report.jpeg',
    '$_p/gold_agent/eve1.jpeg',
    '$_p/gold_agent/night1.jpeg',
    '$_p/gold_agent/eve3.jpeg',
  ];

  static const shopLedger = [
    '$_p/shop_ledger/1.png',
    '$_p/shop_ledger/2.png',
    '$_p/shop_ledger/3.png',
    '$_p/shop_ledger/4.png',
  ];

  static const inflowCare = [
    '$_p/inflow_care/inflowcare_calender.jpeg',
    '$_p/inflow_care/inflowcare_lead.jpeg',
    '$_p/inflow_care/inflowcare_report.jpeg',
  ];

  static const storageMaster = [
    '$_p/storage_master/1.png',
    '$_p/storage_master/2.png',
    '$_p/storage_master/3.png',
  ];

  static const medrxez = [
    '$_p/medrxez/1.png',
    '$_p/medrxez/2.png',
    '$_p/medrxez/3.png',
  ];

  static const mercuHr = [
    '$_p/mercu_hr/1.png',
    '$_p/mercu_hr/2.png',
    '$_p/mercu_hr/3.png',
  ];

  static const studyHub = [
    '$_p/study_hub/1.png',
    '$_p/study_hub/2.png',
    '$_p/study_hub/3.png',
  ];
}
