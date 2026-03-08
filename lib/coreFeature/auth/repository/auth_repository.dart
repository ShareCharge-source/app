/*
 * @Author: Km Muzahid
 * @Date: 2026-01-18 14:40:49
 * @Email: km.muzahid@gmail.com
 */
import 'package:core_kit/core_kit.dart';
import 'package:core_kit/network/request_input.dart';
import 'package:mygarage/config/api/api_end_point.dart';
import 'package:mygarage/coreFeature/auth/entity/change_password_entity.dart';
import 'package:mygarage/coreFeature/auth/entity/forget_pass_entity.dart';
import 'package:mygarage/coreFeature/auth/entity/login_entity.dart';
import 'package:mygarage/coreFeature/auth/entity/signup_entity.dart';
import 'package:mygarage/coreFeature/auth/model/profile_model.dart';

class AuthRepository {
  Future<ResponseState<dynamic>> signup(SignUpEntity entity) async {
    return DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.createUser,
        method: .POST,
        jsonBody: {
          "fullName": entity.fullName,
          "email": entity.email,
          "password": entity.password,
          "role": 'user',
        },
      ),
      responseBuilder: (data) {
        return data;
      },
    );
  }

  Future<ResponseState<dynamic>> login(LoginEntity entity) {
    return DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.login,
        method: .POST,
        jsonBody: {"email": entity.email, "password": entity.password},
      ),
      responseBuilder: (data) {
        return data;
      },
    );
  }

  Future<ResponseState<dynamic>> logout({
    required String refreshToken,
    required String accessToken,
  }) {
    return DioService.instance.request(
      input: RequestInput(
        headers: {'refreshtoken': refreshToken, 'authorization': 'Bearer $accessToken'},
        endpoint: ApiEndPoint.instance.logout,
        method: .POST,
      ),
      responseBuilder: (data) {
        return data;
      },
    );
  }

  Future<ResponseState<dynamic>> sendForgetOtp(String email) {
    return DioService.instance.request(
      showMessage: true,
      input: RequestInput(
        endpoint: ApiEndPoint.instance.forgotPasswordOtp,
        method: .POST,
        jsonBody: {"email": email},
      ),
      responseBuilder: (data) {
        return data;
      },
    );
  }

  Future<ResponseState<dynamic>> sendOtp(String token) {
    return DioService.instance.request(
      showMessage: true,
      input: RequestInput(
        endpoint: ApiEndPoint.instance.resendOtp,
        method: .POST,
        headers: {"token": token},
      ),
      responseBuilder: (data) {
        return data;
      },
    );
  }

  Future<ResponseState<dynamic>> verifyOtp({required String email, required String otp}) {
    return DioService.instance.request(
      showMessage: true,
      input: RequestInput(
        endpoint: ApiEndPoint.instance.verifyOtp,
        headers: {'token': email},
        method: .POST,
        jsonBody: {"otp": int.parse(otp)},
      ),
      responseBuilder: (data) {
        return data;
      },
    );
  }

  Future<ResponseState<dynamic>> resetPassword(ForgetPassEntity entity, String token) {
    return DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.resetPassword,
        method: .PATCH,
        headers: {'token': token},
        jsonBody: {"newPassword": entity.password, "confirmPassword": entity.confirmPassword},
      ),
      responseBuilder: (data) {
        return data;
      },
    );
  }

  Future<ResponseState<ProfileModel?>> getProfile() {
    return DioService.instance.request(
      input: RequestInput(endpoint: ApiEndPoint.instance.myProfile, method: .GET),
      responseBuilder: (data) {
        return ProfileModel.fromJson(data);
      },
    );
  }

  Future<ResponseState> changePassword(ChangePasswordEntity entity) async {
    return DioService.instance.request(
      input: RequestInput(
        endpoint: ApiEndPoint.instance.changePassword,
        method: .POST,
        jsonBody: {"oldPassword": entity.currentPassword, "newPassword": entity.newPassword},
      ),
      responseBuilder: (value) => value,
    );
  }
}
