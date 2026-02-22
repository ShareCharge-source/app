// ignore_for_file: non_constant_identifier_names

/*
 * @Author: Km Muzahid
 * @Date: 2026-02-02 13:59:43
 * @Email: km.muzahid@gmail.com
 */

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/coreFeature/language/cubit/language_cubit.dart';
import 'package:mygarage/coreFeature/language/data/en.dart';
import 'package:mygarage/coreFeature/language/data/string_base.dart'; 

AppStringBase get AppString =>
    appRouter.navigatorKey.currentContext?.read<LanguageCubit>().state.language ?? En.instance;
