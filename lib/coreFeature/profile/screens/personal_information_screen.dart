/*
 * @Author: Km Muzahid
 * @Date: 2026-02-08 11:43:05
 * @Email: km.muzahid@gmail.com
 */

import 'package:auto_route/auto_route.dart';
import 'package:core_kit/core_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mygarage/common_widgets/appbar/appbar_simple.dart';
import 'package:mygarage/config/bloc/cubit_scope.dart';
import 'package:mygarage/constant/app_string.dart';
import 'package:mygarage/constant/constants.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/coreFeature/profile/screens/cubit/personal_info_cubit.dart';
import 'package:mygarage/coreFeature/profile/screens/cubit/personal_info_state.dart';
import 'package:mygarage/gen/assets.gen.dart';

@RoutePage()
class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    return Scaffold(
      appBar: AppBarSimple(title: AppString.personal_information),
      body: Padding(
        padding: Constants.bodyPadding,
        child: FormBuilder(
          entity: null,
          builder: (context, formKey, entity) {
            return CubitScope(
              create: () => PersonalInfoCubit(authCubit)..init(),
              builder: (context, cubit, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    20.height,
                    _imageBuilder(state, cubit, authCubit).center,
                    20.height,
                    buildLabel(AppString.phone_number),

                    buildTextField(
                      "+0987654355",
                      initalValue: authCubit.state.profileModel?.phone,
                      isReadonly: false,
                      onChanged: (value) {
                        cubit.setPhone(value);
                      },
                      prefixIcon: SizedBox(
                        width: 30.w,
                        child: CommonImage(src: Assets.images.countryFlag, fill: BoxFit.fill),
                      ),
                    ),
                    SizedBox(height: 15.h),

                    buildLabel(AppString.email),
                    buildTextField(
                      authCubit.state.profileModel?.email ?? "mrsalex@gmail.com",
                      isReadonly: true,
                    ),
                    if (authCubit.state.role == Role.EV_OWNER) ...[
                      SizedBox(height: 15.h),

                      buildLabel(AppString.ev_brand),
                      buildTextField(
                        "Tesla",
                        initalValue: authCubit.state.profileModel?.evBrand,
                        onChanged: (value) {
                          cubit.onEvBrandChanged(value);
                        },
                      ),
                      SizedBox(height: 15.h),

                      buildLabel(AppString.charger_type),
                      buildRadioGroup(cubit, state),
                      SizedBox(height: 15.h),

                      buildLabel(AppString.select_charging_speed),
                      CommonDropDown(
                        hint: AppString.select_charging_speed,
                        items: ChargingSpeed.values,
                        initalValue:
                            authCubit.state.profileModel?.chargerType != null &&
                                authCubit.state.profileModel?.chargerType?.isNotEmpty == true
                            ? ChargingSpeed.values.firstWhere(
                                (e) =>
                                    e.name.toLowerCase() ==
                                    authCubit.state.profileModel?.chargerSpeed?.toLowerCase(),
                                orElse: () => ChargingSpeed.KWH_3,
                              )
                            : null,
                        textStyle: TextStyle(color: Colors.black87, fontSize: 14.sp),
                        onChanged: (value) {
                          cubit.onChargingSpeedChange(value?.name ?? '');
                        },
                        nameBuilder: (value) => value.displayName,
                      ),
                    ],
                    40.height,
                    CommonButton(
                      titleText: AppString.save_all_changes,
                      buttonWidth: double.infinity,
                      isLoading: state.isLoading,
                      onTap: () {
                        cubit.updateProfile();
                      },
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

  Stack _imageBuilder(PersonalInfoState state, PersonalInfoCubit cubit, AuthCubit authCubit) {
    return Stack(
      children: [
        CommonImage(
          src: state.profileImage?.path ?? authCubit.state.profileModel?.profile ?? '',
          borderRadius: 100,
          height: 100,
          width: 100,
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: GestureDetector(
            onTap: cubit.setProfileImage,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: const Icon(Icons.camera_alt, color: Colors.green),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        text,
        style: TextStyle(fontSize: 14.sp, color: Colors.black87, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget buildTextField(
    String hint, {
    bool isReadonly = false,
    String? initalValue,
    Widget? prefixIcon,
    void Function(String)? onChanged,
  }) {
    return Container(
      decoration: inputBoxDecoration(),
      child: CommonTextField(
        hintText: hint,
        initialText: initalValue,
        validationType: ValidationType.notRequired,
        isReadOnly: isReadonly,
        prefixIcon: prefixIcon,
        onChanged: onChanged,
      ),
    );
  }

  Widget buildRadioGroup(PersonalInfoCubit cubit, PersonalInfoState state) {
    return Row(
      children: [
        customRadioButton(ChargerType.AC, cubit, state),
        SizedBox(width: 30.w),
        customRadioButton(ChargerType.DC, cubit, state),
      ],
    );
  }

  Widget customRadioButton(ChargerType type, PersonalInfoCubit cubit, PersonalInfoState state) {
    final isSelected = state.slectedEvType == type;
    return GestureDetector(
      onTap: () => cubit.selectEvType(type),
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: isSelected ? Colors.green.shade800 : Colors.blueGrey.shade200,
            size: 22.sp,
          ),
          SizedBox(width: 8.w),
          Text(
            type.name,
            style: TextStyle(fontSize: 14.sp, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  BoxDecoration inputBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8.r),
      border: Border.all(color: Colors.grey.shade100),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2)),
      ],
    );
  }
}
