/*
 * @Author: Km Muzahid
 * @Date: 2026-02-08 11:49:21
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mygarage/constant/enums.dart';

class PersonalInfoState extends Equatable {
  final ChargerType slectedEvType;
  final XFile? profileImage;
  final String phone;
  final bool isLoading;

  const PersonalInfoState({
    this.slectedEvType = ChargerType.AC,
    this.profileImage,
    this.phone = '',
    this.isLoading = false,
  });

  @override
  List<Object?> get props => [slectedEvType, profileImage, phone, isLoading];

  PersonalInfoState copyWith({
    ChargerType? slectedEvType,
    XFile? profileImage,
    String? phone,
    bool? isLoading,
  }) {
    return PersonalInfoState(
      slectedEvType: slectedEvType ?? this.slectedEvType,
      profileImage: profileImage ?? this.profileImage,
      phone: phone ?? this.phone,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
