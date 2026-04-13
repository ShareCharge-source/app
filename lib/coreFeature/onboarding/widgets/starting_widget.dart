/*
 * @Author: Km Muzahid
 * @Date: 2026-02-02 12:34:12
 * @Email: km.muzahid@gmail.com
 */
/*
 * @Author: Km Muzahid
 * @Date: 2026-02-02 12:34:12
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/app_bar/common_app_bar.dart';
import 'package:core_kit/button/common_button.dart';
import 'package:core_kit/image/common_image.dart';
import 'package:core_kit/utils/core_screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/coreFeature/language/cubit/language_cubit.dart';
import 'package:mygarage/coreFeature/language/data/de.dart';
import 'package:mygarage/coreFeature/language/data/en.dart';
import 'package:mygarage/gen/assets.gen.dart';

class StartingWidget extends StatelessWidget {
  const StartingWidget({super.key, required this.onTap});

  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3BA54B), Color(0xff096533)],
          stops: [0.0, 0.4],
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 90.w),
      child: Column(
        children: [
          CommonAppBar(
            disableBack: true,
            hideBack: true,
            appbarConfig: AppbarConfig(
              decoration: () => BoxDecoration(color: Colors.transparent),
            ),
          ),
          const Spacer(),
          CommonImage(src: Assets.images.appIcon.path, fill: BoxFit.contain),
          const Spacer(),
          CommonButton(
            buttonWidth: double.infinity,
            buttonRadius: 8,
            buttonColor: const Color(0xFFB0F3BA),
            borderColor: Colors.transparent,
            titleColor: Colors.black,
            titleText: En.instance.get_started,
            onTap: () {
              context.read<LanguageCubit>().changeLanguage(En.instance);
              onTap();
            },
          ),
          10.height,
          CommonButton(
            buttonWidth: double.infinity,
            buttonRadius: 8,
            buttonColor: const Color(0xFFB0F3BA),
            borderColor: Colors.transparent,
            titleColor: Colors.black,
            titleText: De.instance.get_started,
            onTap: () {
              context.read<LanguageCubit>().changeLanguage(De.instance);
              onTap();
            },
          ),
          150.height,
        ],
      ),
    );
  }
}
