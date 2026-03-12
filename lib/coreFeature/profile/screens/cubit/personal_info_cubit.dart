/*
 * @Author: Km Muzahid
 * @Date: 2026-02-08 11:54:24
 * @Email: km.muzahid@gmail.com
 */

import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/config/route/app_router.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/auth/cubit/auth_cubit.dart';
import 'package:mygarage/coreFeature/profile/screens/cubit/personal_info_state.dart';

class PersonalInfoCubit extends SafeCubit<PersonalInfoState> {
  PersonalInfoCubit(this.authCubit) : super(const PersonalInfoState());
  final AuthCubit authCubit;

  final ImagePicker _imagePicker = ImagePicker();

  void init() {
    final user = authCubit.state.profileModel;
    emit(
      state.copyWith(
        phone: user?.phone,
        evBrand: user?.evBrand,
        chargingSpeed: user?.chargerSpeed,

        slectedEvType: ChargerType.values.firstWhere(
          (e) => e.name.toLowerCase() == user?.chargerType?.toLowerCase(),
          orElse: () => ChargerType.AC,
        ),
      ),
    );
  }

  void selectEvType(ChargerType type) {
    emit(state.copyWith(slectedEvType: type));
  }

  void onEvBrandChanged(String value) {
    emit(state.copyWith(evBrand: value));
  }

  void onChargingSpeedChange(String chargingSpeed) {
    emit(state.copyWith(chargingSpeed: chargingSpeed));
  }

  void setPhone(String phone) {
    emit(state.copyWith(phone: phone));
  }

  Future<void> setProfileImage() async {
    final status = await PermissionHelper.request(Permission.photos);
    if (status) {
      final image = await _imagePicker.pickImage(source: ImageSource.gallery);
      emit(state.copyWith(profileImage: image));
    }
  }

  Future<void> updateProfile() async {
    if (state.isLoading) {
      return;
    }
    emit(state.copyWith(isLoading: true));
    final result = await DioService.instance.request(
      showMessage: true,
      input: RequestInput(
        endpoint: ApiEndPoint.instance.updateMyProfile,
        method: .PATCH,
        files: {if (state.profileImage != null) 'profile': state.profileImage!},
        formFields: {
          if (state.phone.isNotEmpty) 'phone': state.phone,
          if (state.evBrand != null) 'ev_brand': state.evBrand,
          if (state.chargingSpeed != null) 'charger_speed': state.chargingSpeed,
          if (authCubit.state.role == Role.EV_OWNER)
            'charger_type': state.slectedEvType.name.toLowerCase(),
        },
      ),
      responseBuilder: (data) => data,
    );
    emit(state.copyWith(isLoading: false));
    if (result.isSuccess) {
      authCubit.getProfile();
      appRouter.pop();
    }
  }
}
