import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';

import 'app.dart';

void main() {
  // Clean URLs on web (/projects/hallmark-caregiver instead of /#/...).
  usePathUrlStrategy();
  // Keep the browser URL in sync when we use context.push / pushReplacement.
  GoRouter.optionURLReflectsImperativeAPIs = true;
  runApp(const PortfolioApp());
}
