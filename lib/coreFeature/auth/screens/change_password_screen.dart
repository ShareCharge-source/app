/*
 * @Author: Km Muzahid
 * @Date: 2026-01-08 12:44:55
 * @Email: km.muzahid@gmail.com
 */
import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/common_widgets/common_widget.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/config/color/app_color.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_flow_cubit.dart';
import 'package:mygarage/coreFeature/auth/entity/change_password_entity.dart';
import 'package:mygarage/coreFeature/notification/notification_button.dart';

@RoutePage()
class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarSimple(
        title: AppString.change_password,
        actions: const [NotificationIconWidget()],
      ),
      body: Padding(
        padding: Constants.bodyPadding,
        child: FormBuilder(
          entity: ChangePasswordEntity(),
          builder: (context, formKey, entity) {
            return CubitScope(
              create: () => AuthFlowCubit(context.read<AuthCubit>()),
              builder: (context, cubit, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    40.height,
                    CommonText(
                      text: AppString.set_your_password,
                      textColor: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ).center,
                    CommonText(
                      text: AppString
                          .in_order_to_keep_your_account_safe_you_need_to_create_a_strong_password,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      textColor: AppColor.textGray,
                      fontSize: 16,
                    ),
                    20.height,

                    // Password Field
                    BuildLabel(AppString.current_password),
                    CommonTextField(
                      hintText: AppString.enter_current_password_here,
                      validationType: ValidationType.validatePassword,
                      prefixIcon: const Icon(Icons.lock_outline),
                      onSaved: (value, controller) {
                        entity.currentPassword = value;
                      },
                    ),
                    10.height,
                    BuildLabel(AppString.new_password),
                    CommonTextField(
                      hintText: AppString.enter_new_password_here,
                      validationType: ValidationType.validatePassword,
                      prefixIcon: const Icon(Icons.lock_outline),
                      onChanged: (value) {
                        entity.newPassword = value;
                      },
                    ),
                    10.height,
                    BuildLabel(AppString.confirm_new_password),
                    CommonTextField(
                      hintText: AppString.enter_confirm_new_password_here,
                      validationType: ValidationType.validatePassword,
                      prefixIcon: const Icon(Icons.lock_outline),
                      originalPassword: () => entity.newPassword ?? '',
                      onSaved: (value, _) {
                        entity.confirmPassword = value;
                      },
                    ),
                    40.height,

                    CommonButton(
                      onTap: () {
                        formKey.currentState?.save();
                        if (formKey.currentState?.validate() ?? false) {
                          cubit.changePassword(entity);
                        }
                      },
                      titleText: AppString.change_password_button,
                      buttonWidth: double.infinity,
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
