/*
 * @Author: Km Muzahid
 * @Date: 2026-02-01 09:37:24
 * @Email: km.muzahid@gmail.com
 */
/*
 * @Author: Km Muzahid
 * @Date: 2026-01-12 16:57:56
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope_value.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/coreFeature/navigation/common_cubit/parking_overview_cubit.dart';
import 'package:mygarage/coreFeature/navigation/cubit/navigation_cubit.dart';
import 'package:mygarage/coreFeature/navigation/cubit/navigation_state.dart';
import 'package:mygarage/coreFeature/navigation/nav_utils/navigator_item.dart';
import 'package:mygarage/coreFeature/notification/notification_button.dart';
import 'package:mygarage/coreFeature/profile/screens/profile_screen.dart';
import 'package:mygarage/features/ev_owner/booking_info/screens/ev_booking_info_screen.dart';
import 'package:mygarage/features/ev_owner/ev_home/ev_home_screen.dart';
import 'package:mygarage/features/ev_owner/payments/screens/payment_screen.dart';
import 'package:mygarage/features/parking_owner/booking/screens/p_booking_screen.dart';
import 'package:mygarage/features/parking_owner/p_owner_home/screens/park_owner_home.dart';
import 'package:mygarage/features/parking_owner/space/screens/space_screen.dart';
import 'package:mygarage/gen/assets.gen.dart';

final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

@RoutePage()
class NavigationScreen extends StatelessWidget {
  const NavigationScreen({super.key});

  List<NavigatorItem> getpage(Role role) {
    final evItems = <NavigatorItem>[
      NavigatorItem(imagePath: Assets.navigators.home, screen: const EvHomeScreen()),
      NavigatorItem(imagePath: Assets.navigators.booking, screen: const EvBookingInfoScreen()),
      NavigatorItem(imagePath: Assets.navigators.payment, screen: const PaymentScreen()),
      NavigatorItem(imagePath: Assets.navigators.profile, screen: const ProfileScreen()),
    ];

    final parkItems = <NavigatorItem>[
      NavigatorItem(imagePath: Assets.navigators.home, screen: const ParkOwnerHome()),
      NavigatorItem(imagePath: Assets.navigators.myspace, screen: const SpaceScreen()),
      NavigatorItem(imagePath: Assets.navigators.booking, screen: const PBookingScreen()),
      NavigatorItem(imagePath: Assets.navigators.profile, screen: const ProfileScreen()),
    ];

    if (role == Role.EV_OWNER) { 
      return evItems;
    } else {
      return parkItems;
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = context.read<AuthCubit>().state.role;

    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => ParkingOverviewCubit())],
      child: CubitScopeValue(
        cubit: context.read<NavigationCubit>()..onInt(),
        builder: (context, cubit, state) {
          var title = '';
          Widget? titleWidget;
          if (role == Role.PARKING_OWNER) {
            if (state.currentIndex == 1) {
              title = AppString.my_spaces;
            } else if (state.currentIndex == 2) {
              title = AppString.bookings;
            } else if (state.currentIndex == 0) {
              titleWidget = CommonImage(src: Assets.images.appIcon.path);
            }
          }
          return Scaffold(
            key: scaffoldKey,
            appBar: role == Role.PARKING_OWNER && (title.isNotEmpty || titleWidget != null)
                ? AppBarSimple(
                    title: title,
                    titleWidget: titleWidget,
                    hideBack: true,
                    disableBack: true,
                    actions: [const NotificationIconWidget()],
                  )
                : null,
            backgroundColor: AppColor.background,
            body: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (child, animation) {
                return SlideTransition(
                  position: Tween(
                    begin: const Offset(0.2, 0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: KeyedSubtree(
                key: ValueKey(state.currentIndex),
                child: currentPage(role, state.currentIndex),
              ),
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: state.currentIndex,
              backgroundColor: AppColor.background,
              onTap: (index) => cubit.changeIndex(index),
              items: getpage(role)
                  .asMap()
                  .map(
                    (index, value) => MapEntry(
                      index,
                      _navBuilder(index: index, image: value.imagePath, state: state),
                    ),
                  )
                  .values
                  .toList(),
            ),
            // drawer: const DrawerWidget(),
          );
        },
      )
    );
  }

  Widget currentPage(Role role, int index) {
    final screen = getpage(role)[index].screen;
    AppLogger.info('Switched to -> ${screen.runtimeType.toString()}', tag: 'Navigation');
    return screen;
  }

  BottomNavigationBarItem _navBuilder({
    required int index,
    required String image,
    required NavigationState state,
  }) {
    final isSelected = index == state.currentIndex;

    final icon = AnimatedScale(
      scale: isSelected ? 1.05 : 1.0,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutBack,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        padding: isSelected ? const EdgeInsets.all(8) : EdgeInsets.zero,
        margin: const EdgeInsets.only(top: 2),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
            bottomLeft: Radius.circular(25),
          ),
          gradient: LinearGradient(
            colors: isSelected
                ? [AppColor.secondary, AppColor.primary]
                : [AppColor.background, AppColor.background],
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColor.primary.withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [],
        ),
        child: CommonImage(
          size: isSelected ? 25 : 30,
          fill: BoxFit.contain,
          src: image,
          imageColor: isSelected ? Colors.white : Colors.grey,
        ),
      ),
    );

    return BottomNavigationBarItem(label: '', icon: icon);
  }
}
