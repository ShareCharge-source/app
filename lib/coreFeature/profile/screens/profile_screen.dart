import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope_value.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/config/route/app_router.gr.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_state.dart';
import 'package:mygarage/coreFeature/language/cubit/language_cubit.dart';
import 'package:mygarage/coreFeature/language/data/de.dart';
import 'package:mygarage/coreFeature/language/data/en.dart';
import 'package:mygarage/coreFeature/navigation/cubit/navigation_cubit.dart';
import 'package:mygarage/coreFeature/navigation/widget/account_delete_widget.dart';
import 'package:mygarage/coreFeature/navigation/widget/logout_dailog.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) { 
    return CubitScopeValue(
      cubit: context.read<AuthCubit>(),
      builder: (context, cubit, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                surfaceTintColor: Colors.transparent,
                expandedHeight: 230.h,
                pinned: true,
                backgroundColor: Colors.transparent,
                leading: const SizedBox.shrink(),
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.pin,
                  titlePadding: EdgeInsets.zero,
                  title: LayoutBuilder(
                    builder: (context, constraints) {
                      final top = constraints.biggest.height;
                      final isCollapsed =
                          top <= (kToolbarHeight + MediaQuery.of(context).padding.top) + 40;
                      return isCollapsed
                          ? appBar(state) // small title widget
                          : const SizedBox.shrink(); // hide title when expanded
                    },
                  ),
                  background: _buildHeader(state), // large header widget
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildNotificationSwitch(),
                    _buildMenuTile(AppString.payment_history, () {
                      if (state.role == Role.EV_OWNER) {
                        context.read<NavigationCubit>().changeIndex(2);
                      }
                    }),
                    if (state.profileModel?.isStripeConnectedAccount != true &&
                        state.role == Role.PARKING_OWNER)
                      _buildMenuTile(AppString.connect_stripe, () {
                        appRouter.push(const ActivePaymentRoute());
                      }),
                    if (state.profileModel?.isStripeConnectedAccount == true &&
                        state.profileModel?.stripeConnectedDashboardUrl != null)
                      _buildMenuTile(AppString.stripe_dashboard, () {
                        appRouter.push(
                          PaymentWebView(
                            checkoutUrl: state.profileModel!.stripeConnectedDashboardUrl!,
                            onCancel: () {},
                            onSuccess: () {},
                          ),
                        );
                      }),
                    _buildSectionTitle(AppString.account),
                    _buildMenuTile(AppString.change_password, () {
                      appRouter.push(const ChangePasswordRoute());
                    }),
                    _buildMenuTile(AppString.personal_information, () {
                      appRouter.push(const PersonalInformationRoute());
                    }),
                    _buildMenuTile(AppString.faqs, () {
                      appRouter.push(const FaqRoute());
                    }),
                    _buildMenuTile(AppString.about_us, () {
                      appRouter.push(const AboutUsRoute());
                    }),
                    _buildMenuTile(AppString.change_language, () {
                      showDialog<Widget>(
                        context: context,
                        builder: (context) => _buildLanguageDialog(context),
                      );
                    }),
                    _buildMenuTile(
                      state.role == Role.EV_OWNER
                          ? AppString.switch_to_parking_owner
                          : AppString.switch_to_ev_owner,
                      () {
                        cubit.switchRole();
                      },
                    ),

                    const SizedBox(height: 20),
                    _buildActionButton(
                      AppString.logout,
                      Icons.logout_outlined,
                      AppColor.textGray,
                      () {
                        showDialog<Widget>(
                          context: context,
                          builder: (context) => const Dialog(child: LogoutAlertWidget()),
                        );
                      },
                    ),
                    15.height,
                    _buildActionButton(
                      AppString.delete_account,
                      Icons.delete_outline,
                      AppColor.textGray,
                      () {
                        showDialog<Widget>(
                          context: context,
                          builder: (context) => const Dialog(child: AccountDeleteWidget()),
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                  ]),
                ),
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildLanguageDialog(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 20, bottom: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Text(
              AppString.change_language,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColor.primary),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: () {
                  context.read<LanguageCubit>().changeLanguage(En.instance);
                  Navigator.pop(context);
                },
                child: CommonText(
                  top: 10,
                  right: 10,
                  left: 10,
                  bottom: 10,
                  text: 'English',
                  textColor: Colors.black,

                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  backgroundColor: AppColor.accentColor.withValues(alpha: 0.1),
                  borderRadious: 12,
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: () {
                  context.read<LanguageCubit>().changeLanguage(De.instance);
                  Navigator.pop(context);
                },
                child: CommonText(
                  top: 10,
                  right: 10,
                  left: 10,
                  bottom: 10,
                  text: 'Nederlands',
                  textColor: Colors.black,

                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  backgroundColor: AppColor.accentColor.withValues(alpha: 0.1),
                  borderRadious: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget appBar(AuthState state) {
    return AppBarSimple(
      hideBack: true,
      titleWidget: Row(
        children: [
          10.width,
          Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: CommonImage(
              src: state.profileModel?.profile ?? '',
              size: 50,
              borderRadius: 50,
            ),
          ),
          10.width,
          Text(
            state.profileModel?.fullName ?? '',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Serif'),
          ),
        ],
      ),
      actions: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
          child: const Icon(Icons.notifications_none, color: Colors.green),
        ),
      ],
      title: '',
    );
  }

  Widget _buildHeader(AuthState state) {
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        const Positioned.fill(child: SizedBox(height: 230, width: double.infinity)),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 160.h,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColor.secondary, AppColor.primary],
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(50.r)),
            ),
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.notifications_none, color: Colors.green),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 30,
          child: Column(
            children: [
              Text(
                AppString.profile,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              10.height,
              CommonImage(
                src: state.profileModel?.profile ?? '',
                borderRadius: 100,
                size: 100,
              ),
              const SizedBox(height: 10),
              CommonText(
                text: state.profileModel?.fullName ?? '',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                textColor: Colors.black,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
      ),
    );
  }

  Widget _buildNotificationSwitch() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CommonText(
          text: AppString.notification,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          textColor: Colors.black87,
        ),
        Transform.scale(
          scale: .7, // Increases the size by 50%
          child: Switch(
            value: true,
            onChanged: (val) {},
            activeThumbColor: Colors.cyan,
            inactiveThumbColor: AppColor.outlineColor,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuTile(String title, Function() onTap) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        color: AppColor.listMenuColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        title: Text(title, style: const TextStyle(color: Colors.black54)),
        trailing: const Icon(Icons.chevron_right, color: Colors.blue),
        onTap: onTap,
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color, Function() onTap) {
    return CommonButton(
      buttonColor: AppColor.background,
      borderColor: color,
      buttonWidth: double.infinity,
      prefix: Icon(icon, color: color),
      titleText: label,
      titleColor: color,
      onTap: onTap,
      borderWidth: 1,
    );
  }
}
