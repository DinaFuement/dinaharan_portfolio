import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../constants/app_links.dart';

enum ContactResult { sent, invalid, unavailable }

/// Posts the contact form to the /api/contact function (saves to Firebase,
/// emails you + the visitor, pushes to your phone).
class ContactRepository {
  const ContactRepository();

  /// Local testing: flutter run --dart-define=API_BASE=http://localhost:3000
  static const _apiBase = String.fromEnvironment('API_BASE');

  Uri? get _endpoint {
    if (_apiBase.isNotEmpty) return Uri.parse('$_apiBase${AppLinks.contactApiPath}');
    if (kIsWeb) return Uri.parse(AppLinks.contactApiPath); // same origin
    final site = AppLinks.siteUrl;
    if (site == null) return null; // not published yet
    return Uri.parse('$site${AppLinks.contactApiPath}');
  }

  Future<ContactResult> send({
    required String name,
    required String email,
    required String message,
    String website = '', // honeypot, always empty for real users
  }) async {
    final uri = _endpoint;
    if (uri == null) return ContactResult.unavailable;
    try {
      final res = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'name': name,
              'email': email,
              'message': message,
              'website': website,
              'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
            }),
          )
          .timeout(const Duration(seconds: 20));
      if (res.statusCode == 200) return ContactResult.sent;
      if (res.statusCode == 400) return ContactResult.invalid;
      return ContactResult.unavailable;
    } catch (_) {
      return ContactResult.unavailable;
    }
  }
}
