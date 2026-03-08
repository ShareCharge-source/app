/*
 * @Author: Km Muzahid
 * @Date: 2026-02-02 18:51:31
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/app_bar/common_app_bar.dart';
import 'package:core_kit/image/common_image.dart';
import 'package:core_kit/utils/core_screen_utils.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/gen/assets.gen.dart';

CommonAppBar AppBarGradientExpanded({
  bool hideBack = false,
  AlignmentGeometry? titleAlignment,
  Widget? titleWidget,
  List<Widget>? actions,
}) {
  return CommonAppBar(
    disableBack: hideBack,
    hideBack: hideBack,
    appbarConfig: AppbarConfig(
      height: 160,
      leadingAlignment: .topCenter,
      titleAlignment: .bottomCenter,
      leadingPadding: EdgeInsets.only(top: 10.h, left: 16),
      actions: actions,
      decoration: () => BoxDecoration(
        gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColor.secondary, AppColor.primary],
      
    ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
    ), 
    titleWidget:
        titleWidget ?? CommonImage(src: Assets.images.appIcon.path, width: 215, height: 86),
 
  );
}
