/*
 * @Author: Km Muzahid
 * @Date: 2026-01-11 11:48:18
 * @Email: km.muzahid@gmail.com
 */
import 'dart:async';

import 'package:core_kit/snackbar/snackbar.dart';
import 'package:mygarage/config/bloc/safe_cubit.dart';
import 'package:mygarage/coreFeature/auth/cubit/otp_state.dart';
import 'package:mygarage/coreFeature/auth/repository/auth_repository.dart';

class OtpCubit extends SafeCubit<OtpState> {
  OtpCubit() : super(const OtpState());
  final AuthRepository _authRepository = AuthRepository();
  Timer? _timer;

  Future<void> resetState() async {
    emit(const OtpState());
  }

  Future<void> sendOtp(String? username, {bool isResend = false}) async {
  
    //uncomment it on integration
    if (state.isLoading) {
      showSnackBar('Please wait for the current request to complete', type: SnackBarType.warning);
      return;
    }
    if (_timer?.isActive == true) {
      showSnackBar('Resent Code in ${state.count} seconds', type: SnackBarType.warning);
      return;
    }
    emit(state.copyWith(isLoading: true, isOtpSent: false, username: username, isResend: isResend));
    final result = username != null
        ? await _authRepository.sendForgetOtp(username)
        : await _authRepository.sendOtp(state.token ?? '');
    if (result.isSuccess) {
      emit(
        state.copyWith(
          isLoading: false,
          isOtpSent: true,
          token: result.data['forgetToken'] ?? state.token,
        ),
      );
      _startTimer();
    } else {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> verifyOtp(
    String otp,
    Function({required String token, required String email}) onSuccess,
  ) async { 
    if (state.isLoading) return;
    final result = await _authRepository.verifyOtp(email: state.token ?? '', otp: otp);
    if (result.isSuccess) {
      emit(state.copyWith(isVerified: true, isLoading: false));
      onSuccess(token: state.token ?? '', email: state.username);
    } else {
      emit(state.copyWith(isLoading: false));
    }
  }

  void alreadyOtpSent(String? username, {String? token}) {
    if (_timer?.isActive == true) {
      showSnackBar('Resent Code in ${state.count} seconds', type: SnackBarType.warning);
      return;
    }
    emit(state.copyWith(isLoading: false, isOtpSent: true, username: username, token: token));
    _startTimer();
  }

  void _startTimer() {
    emit(state.copyWith(count: state.maxCount));
    _timer = null;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      emit(state.copyWith(count: state.count - 1));
      if (state.count == 0) {
        _timer?.cancel();
        _timer = null;
      }
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
