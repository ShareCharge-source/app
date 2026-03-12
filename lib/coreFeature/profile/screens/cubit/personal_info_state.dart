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
  final String? evBrand;
  final String? chargingSpeed;

  const PersonalInfoState({
    this.slectedEvType = ChargerType.AC,
    this.profileImage,
    this.phone = '',
    this.isLoading = false,
    this.evBrand,
    this.chargingSpeed
  });

  @override
  List<Object?> get props => [
    slectedEvType,
    profileImage,
    phone,
    isLoading,
    evBrand,
    chargingSpeed,
  ];

  PersonalInfoState copyWith({
    ChargerType? slectedEvType,
    XFile? profileImage,
    String? phone,
    bool? isLoading,
    String? evBrand,
    String? chargingSpeed

  }) {
    return PersonalInfoState(
      slectedEvType: slectedEvType ?? this.slectedEvType,
      profileImage: profileImage ?? this.profileImage,
      phone: phone ?? this.phone,
      isLoading: isLoading ?? this.isLoading,
      evBrand: evBrand ?? this.evBrand,
      chargingSpeed: chargingSpeed ?? this.chargingSpeed
    );
  }
}
