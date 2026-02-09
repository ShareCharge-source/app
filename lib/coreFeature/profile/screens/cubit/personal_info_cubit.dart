/*
 * @Author: Km Muzahid
 * @Date: 2026-02-08 11:54:24
 * @Email: km.muzahid@gmail.com
 */

import 'package:core_kit/core_kit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/profile/screens/cubit/personal_info_state.dart';

class PersonalInfoCubit extends SafeCubit<PersonalInfoState> {
  PersonalInfoCubit() : super(const PersonalInfoState());

  final ImagePicker _imagePicker = ImagePicker();

  void selectEvType(ChargerType type) {
    emit(state.copyWith(slectedEvType: type));
  }

  Future<void> setProfileImage() async {
    print('setProfileImage');
    final status = await PermissionHelper.request(Permission.photos);
    if (status) {
      final image = await _imagePicker.pickImage(source: ImageSource.gallery);
      emit(state.copyWith(profileImage: image));
    }
  }
}
