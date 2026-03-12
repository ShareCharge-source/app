import 'package:auto_route/auto_route.dart';
import 'package:core_kit/text/common_text.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/coreFeature/terms/cubit/policy_cubit.dart';

@RoutePage()
class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(title: AppString.about_us),
      body: SingleChildScrollView(
        child: CubitScope(
          create: () => PolicyCubit()..getAboutUs(),
          builder: (_, _, state) {
            return CommonText(text: state.aboutUs ?? '');
          },
        ),
      ),
    );
  }
}
