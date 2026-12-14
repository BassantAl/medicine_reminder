import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medicine_reminder/core/services/shared_refernces_singletone.dart';

class LocaleCubit extends Cubit<Locale> {
  static const String _localeKey = 'app_locale';

  LocaleCubit() : super(_getSavedLocale());

  static Locale _getSavedLocale() {
    final savedLanguage =
        SharedReferncesSingletone.getString(key: _localeKey);

    if (savedLanguage == null) {
      return const Locale('ar');
    }

    return Locale(savedLanguage);
  }

  Future<void> changeLocale(Locale locale) async {
    if (state == locale) return;

    await SharedReferncesSingletone.setString(
      key: _localeKey,
      value: locale.languageCode,
    );

    emit(locale);
  }
}