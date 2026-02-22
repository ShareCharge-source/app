/*
 * @Author: Km Muzahid
 * @Date: 2026-01-08 17:14:27
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/text/common_text.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/constant/app_string.dart';

@RoutePage()
class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(title: AppString.terms_and_condition),
      body: Center(
        child: CommonText(
          text: AppString.terms_and_condition,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
