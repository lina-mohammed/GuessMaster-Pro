import 'package:flutter/material.dart';

/// App-wide locale state: immediate switching, Arabic default.
class LocaleController {
  LocaleController._();
  static final ValueNotifier<Locale> locale =
      ValueNotifier<Locale>(const Locale('ar'));
}
