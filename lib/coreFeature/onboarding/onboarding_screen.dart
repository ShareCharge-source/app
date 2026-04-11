/*
 * @Author: Km Muzahid
 * @Date: 2026-01-08 10:38:30
 * @Email: km.muzahid@gmail.com
 */

import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/app_string.dart' show AppString, En;
import 'package:mygarage/coreFeature/onboarding/widgets/starting_widget.dart';
import 'package:mygarage/gen/assets.gen.dart';

@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool showPages = false;
  List<Map<String, Function>> pages = [
    {
      'title': () => AppString.welcome_to_sharecharge,
      'subtitle': () =>
          AppString.find_ev_charging_points_and_rental_parking_spaces_easily,
      'image': () => Assets.images.onboarding1.path,
    },
    {
      'title': () => AppString.search_book_charging_points,
      'subtitle': () => AppString
          .quickly_find_nearby_charging_stations_and_reserve_your_spot_directly,
      'image': () => Assets.images.onboarding2.path,
    },
    {
      'title': () => AppString.rent_your_parking_space,
      'subtitle': () =>
          AppString.earn_money_with_your_parking_spaces_by_offering_ev_charging,
      'image': () => Assets.images.onboarding3.path,
    },
  ];

  late PageController pageController;

  int pageIndex = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: 0);
    pageController.addListener(() {
      setState(() {
        pageIndex = pageController.page!.round();
      });
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: !showPages
          ? null
          : CommonAppBar(
              disableBack: true,
              hideBack: true,
              appbarConfig: AppbarConfig(
                height: 160,
                leadingAlignment: .topCenter,
                titleAlignment: .bottomCenter,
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

              titleWidget: CommonImage(
                src: Assets.images.appIcon.path,
                width: 215,
                height: 86,
              ),
            ),
      body: showPages
          ? Column(
              children: [
                SizedBox(
                  height:
                      MediaQuery.of(context).size.height * 0.6, // 75% of screen
                  child: PageView.builder(
                    controller: pageController,
                    itemCount: pages.length,
                    itemBuilder: (context, index) {
                      return _page(
                        pages[index]['title']!(),
                        pages[index]['subtitle']!(),
                        pages[index]['image']!(),
                      );
                    },
                  ),
                ),
                10.height,
                _pageIndicator(),
                20.height,

                CommonButton(
                  onTap: () {
                    if (pageController.page == pages.length - 1) {
                      appRouter.replace(const LoginRoute());
                    } else {
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    }
                  },
                  buttonWidth: 221,

                  titleText: pageIndex == pages.length - 1
                      ? AppString.continueString
                      : AppString.next,
                ),
              ],
            )
          : StartingWidget(
              onTap: () {
                setState(() {
                  showPages = true;
                });
              },
            ),
    );
  }

  Widget _pageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(pages.length, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: pageIndex == index ? AppColor.primary : Colors.grey,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }

  Column _page(String title, String subtitle, String image) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            CommonText(
              text: title,
              fontSize: 24.sp,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.left,
              left: 10,
              right: 10,
            ),
            CommonText(
              text: subtitle,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.left,
              left: 10,
              right: 10,
            ),
          ],
        ),
        AspectRatio(
          aspectRatio: 1,
          child: CommonImage(
            src: image,
            width: double.infinity,
            fill: BoxFit.fitWidth,
          ),
        ),
      ],
    );
  }
}
