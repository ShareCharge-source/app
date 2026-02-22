/*
 * @Author: Km Muzahid
 * @Date: 2026-02-22 09:16:49
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/coreFeature/language/data/string_base.dart';

class LanguageState extends Equatable {
  final AppStringBase language;
  final Locale locale;
  const LanguageState({required this.language, this.locale = const Locale('en')});

  LanguageState copyWith({AppStringBase? language, Locale? locale}) {
    return LanguageState(language: language ?? this.language, locale: locale ?? this.locale);
  }

  @override
  List<Object?> get props => [language, locale];
}
