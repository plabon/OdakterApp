import 'package:flutter/material.dart';

/// Supported locales in the app
class AppLocales {
  AppLocales._();

  static const Locale english = Locale('en', 'US');
  static const Locale bengali = Locale('bn', 'BD');

  static const List<Locale> supportedLocales = [english, bengali];

  static const Locale defaultLocale = bengali;
}
