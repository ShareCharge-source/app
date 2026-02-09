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

  const PersonalInfoState({this.slectedEvType = ChargerType.AC, this.profileImage});

  @override
  List<Object?> get props => [slectedEvType, profileImage];

  PersonalInfoState copyWith({ChargerType? slectedEvType, XFile? profileImage}) {
    return PersonalInfoState(
      slectedEvType: slectedEvType ?? this.slectedEvType,
      profileImage: profileImage ?? this.profileImage,
    );
  }
}
