import 'package:flutter/material.dart';

/// App Localizations - supports English and Bengali
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // App
      'app_name': 'ODakter',

      // Home page
      'which_specialist': 'Which specialist do you want to see?',
      'select': 'Select',
      'see_doctor_now': 'See Doctor Now',
      'currently_seeing_patients': 'Currently seeing patients:',
      'see_more': 'See More',

      // Specialties
      'pediatrics': 'Pediatrics',
      'gynecology_obstetrics': 'Gynecology & Obstetrics',
      'general_medicine': 'General Medicine',
      'medicine': 'Medicine',
      'cardiology': 'Heart / Cardiology',

      // Doctor
      'online': 'Online',
      'offline': 'Offline',
      'doctor': 'Doctor',
      'years_experience': 'years experience',

      // Common
      'loading': 'Loading...',
      'error': 'Error',
      'retry': 'Retry',
      'cancel': 'Cancel',
      'ok': 'OK',
      'yes': 'Yes',
      'no': 'No',
    },
    'bn': {
      // App
      'app_name': 'ওডাক্তার',

      // Home page
      'which_specialist': 'কোন বিষয় ডাক্তার দেখতে চান ?',
      'select': 'সিলেক্ট',
      'see_doctor_now': 'এখনি ডাক্তার দেখতে চাই',
      'currently_seeing_patients': 'এই মুহূর্তে রোগী দেখছেনঃ',
      'see_more': 'আরও দেখুন',

      // Specialties
      'pediatrics': 'শিশু',
      'gynecology_obstetrics': 'গাইনি ও অবস',
      'general_medicine': 'সাধারণ চিকিৎসা',
      'medicine': 'মেডিসিন',
      'cardiology': 'হার্ট / কার্ডিও',

      // Doctor
      'online': 'অনলাইন',
      'offline': 'অফলাইন',
      'doctor': 'ডাক্তার',
      'years_experience': 'বছরের অভিজ্ঞতা',

      // Common
      'loading': 'লোড হচ্ছে...',
      'error': 'ত্রুটি',
      'retry': 'আবার চেষ্টা করুন',
      'cancel': 'বাতিল',
      'ok': 'ঠিক আছে',
      'yes': 'হ্যাঁ',
      'no': 'না',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['en']?[key] ??
        key;
  }

  // Getters for easy access
  String get appName => translate('app_name');
  String get whichSpecialist => translate('which_specialist');
  String get select => translate('select');
  String get seeDoctorNow => translate('see_doctor_now');
  String get currentlySeeingPatients => translate('currently_seeing_patients');
  String get seeMore => translate('see_more');

  // Specialties
  String get pediatrics => translate('pediatrics');
  String get gynecologyObstetrics => translate('gynecology_obstetrics');
  String get generalMedicine => translate('general_medicine');
  String get medicine => translate('medicine');
  String get cardiology => translate('cardiology');

  // Doctor
  String get online => translate('online');
  String get offline => translate('offline');
  String get doctor => translate('doctor');
  String get yearsExperience => translate('years_experience');

  // Common
  String get loading => translate('loading');
  String get error => translate('error');
  String get retry => translate('retry');
  String get cancel => translate('cancel');
  String get ok => translate('ok');
  String get yes => translate('yes');
  String get no => translate('no');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'bn'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
