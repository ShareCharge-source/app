/*
 * @Author: Km Muzahid
 * @Date: 2026-02-22 09:16:28
 * @Email: km.muzahid@gmail.com
 */
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/storage/storage_key.dart';
import 'package:mygarage/coreFeature/language/cubit/language_state.dart';
import 'package:mygarage/coreFeature/language/data/de.dart';
import 'package:mygarage/coreFeature/language/data/en.dart';
import 'package:mygarage/coreFeature/language/data/string_base.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(LanguageState(language: En.instance, locale: const Locale('en')));
  Future<void> init() async {
    final languageCode = await StorageService.instance.language;
    if (languageCode == 'en') {
      emit(state.copyWith(language: En.instance, locale: const Locale('en')));
    } else {
      emit(state.copyWith(language: De.instance, locale: const Locale('nl', 'NL')));
    }
  }

  void changeLanguage(AppStringBase language) {
    if (language is En) {
      StorageService.instance.language = 'en';
    } else {
      StorageService.instance.language = 'nl';
    }
    emit(
      state.copyWith(
        language: language,
        locale: language is En ? const Locale('en') : const Locale('nl', 'NL'),
      ),
    );
  }
}
