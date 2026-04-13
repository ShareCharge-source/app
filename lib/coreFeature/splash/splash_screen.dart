/*
 * @Author: Km Muzahid
 * @Date: 2026-01-07 15:57:37
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/gen/assets.gen.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthCubit>().init();
    });
    return Scaffold(
      body: Container(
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
            CommonImage(
              src: Assets.images.appIcon.path,
              fill: BoxFit.contain,
              width: MediaQuery.of(context).size.width * 0.54,
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
