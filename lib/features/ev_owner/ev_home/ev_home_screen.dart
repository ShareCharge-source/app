/*
 * @Author: Km Muzahid
 * @Date: 2026-02-04 14:11:48
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/image/common_image.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/gen/assets.gen.dart';

class EvHomeScreen extends StatelessWidget {
  const EvHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: CommonImage(src: Assets.images.mapSampleImage.path, fill: BoxFit.fill),
        ),
      ],
    );
  }
}
