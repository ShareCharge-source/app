/*
 * @Author: Km Muzahid
 * @Date: 2026-01-08 10:38:30
 * @Email: km.muzahid@gmail.com
 */

import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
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
      body: showPages
          ? Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3BA54B), Color(0xff096533)],
                  stops: [0.0, 0.4],
                ),
              ),
              child: Column(
                children: [
                  CommonAppBar(
                    disableBack: true,
                    hideBack: true,
                    appbarConfig: AppbarConfig(
                      decoration: () =>
                          BoxDecoration(color: Colors.transparent),
                    ),
                  ),
                  CommonImage(
                    src: Assets.images.appIcon.path,
                    width: 215,
                    height: 86,
                    enableAspectRatio: true,
                  ),
                  8.height,
                  CommonImage(
                    src: Assets.images.seperator,
                    width: CoreScreenUtils.deviceSize.width * .7,
                    enableAspectRatio: true,
                  ),
                  SizedBox(
                    height:
                        MediaQuery.of(context).size.height *
                        0.5, // 75% of screean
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
                  20.height,
                  _pageIndicator(),
                  20.height,

                  Padding(
                    padding: const .symmetric(horizontal: 16),
                    child: CommonButton(
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF3BA54B), Color(0xff096533)],
                        stops: [0.2, 0.9],
                      ),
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
                      buttonWidth: .infinity,

                      titleText: pageIndex == pages.length - 1
                          ? AppString.continueString
                          : AppString.next,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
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
          width: pageIndex == index ? 12 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: pageIndex == index ? Colors.white : Colors.grey,
            borderRadius: BorderRadius.circular(4),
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
              fontSize: 28,
              fontWeight: FontWeight.w600,
              textColor: Colors.white,
              textAlign: TextAlign.center,
              left: 16,
              right: 16,
            ),
            10.height,
            CommonText(
              text: subtitle,
              fontSize: 16,
              fontWeight: FontWeight.w400,
              textColor: Colors.white.withValues(alpha: 0.8),
              textAlign: TextAlign.center,
              isDescription: true,
              left: 16,
              right: 16,
            ),
          ],
        ),
        4.height,
        CommonImage(
          src: Assets.images.seperator,
          width: CoreScreenUtils.deviceSize.width * .7,
          enableAspectRatio: true,
        ),
        4.height,
        CommonImage(src: image, width: double.infinity, fill: BoxFit.fill),
      ],
    );
  }
}
