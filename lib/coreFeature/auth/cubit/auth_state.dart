/*
 * @Author: Km Muzahid
 * @Date: 2026-01-07 14:11:36
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';
import 'package:mygarage/constant/enums.dart';
import 'package:mygarage/coreFeature/auth/model/profile_model.dart';

class AuthState extends Equatable {
  final String accessToken;
  final String refreshToken;
  final bool isLoading;
  final Role role;
  final ProfileModel? profileModel;

  const AuthState({
    this.accessToken = '',
    this.refreshToken = '',
    this.isLoading = false,
    this.role = Role.EV_OWNER,
    this.profileModel,
  });

  AuthState copyWith({
    String? accessToken,
    String? refreshToken,
    bool? isLoading,
    Role? role,
    ProfileModel? profileModel,
  }) {
    return AuthState(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      isLoading: isLoading ?? this.isLoading,
      role: role ?? this.role,
      profileModel: profileModel ?? this.profileModel,
    );
  }

  @override
  List<Object?> get props => [accessToken, refreshToken, isLoading, role, profileModel];
}
