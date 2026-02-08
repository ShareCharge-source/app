// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i16;
import 'package:flutter/material.dart' as _i17;
import 'package:mygarage/coreFeature/about_us/about_us_screen.dart' as _i1;
import 'package:mygarage/coreFeature/auth/screens/change_password_screen.dart'
    as _i2;
import 'package:mygarage/coreFeature/auth/screens/login_screen.dart' as _i4;
import 'package:mygarage/coreFeature/auth/screens/reset_password_screen.dart'
    as _i10;
import 'package:mygarage/coreFeature/auth/screens/send_otp_screen.dart' as _i12;
import 'package:mygarage/coreFeature/auth/screens/sign_up_screen.dart' as _i13;
import 'package:mygarage/coreFeature/faq/screens/faq_screen.dart' as _i3;
import 'package:mygarage/coreFeature/navigation/screens/navigation_screen.dart'
    as _i5;
import 'package:mygarage/coreFeature/notification/notification_screen.dart'
    as _i6;
import 'package:mygarage/coreFeature/onboarding/onboarding_screen.dart' as _i7;
import 'package:mygarage/coreFeature/profile/screens/personal_information_screen.dart'
    as _i8;
import 'package:mygarage/coreFeature/splash/splash_screen.dart' as _i14;
import 'package:mygarage/coreFeature/terms/privacy_policy_screen.dart' as _i9;
import 'package:mygarage/coreFeature/terms/terms_of_use_screen.dart' as _i15;
import 'package:mygarage/features/ev_owner/booking/screens/schedule_booking_screen.dart'
    as _i11;

/// generated route for
/// [_i1.AboutUsScreen]
class AboutUsRoute extends _i16.PageRouteInfo<void> {
  const AboutUsRoute({List<_i16.PageRouteInfo>? children})
    : super(AboutUsRoute.name, initialChildren: children);

  static const String name = 'AboutUsRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i1.AboutUsScreen();
    },
  );
}

/// generated route for
/// [_i2.ChangePasswordScreen]
class ChangePasswordRoute extends _i16.PageRouteInfo<void> {
  const ChangePasswordRoute({List<_i16.PageRouteInfo>? children})
    : super(ChangePasswordRoute.name, initialChildren: children);

  static const String name = 'ChangePasswordRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i2.ChangePasswordScreen();
    },
  );
}

/// generated route for
/// [_i3.FaqScreen]
class FaqRoute extends _i16.PageRouteInfo<void> {
  const FaqRoute({List<_i16.PageRouteInfo>? children})
    : super(FaqRoute.name, initialChildren: children);

  static const String name = 'FaqRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i3.FaqScreen();
    },
  );
}

/// generated route for
/// [_i4.LoginScreen]
class LoginRoute extends _i16.PageRouteInfo<void> {
  const LoginRoute({List<_i16.PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i4.LoginScreen();
    },
  );
}

/// generated route for
/// [_i5.NavigationScreen]
class NavigationRoute extends _i16.PageRouteInfo<void> {
  const NavigationRoute({List<_i16.PageRouteInfo>? children})
    : super(NavigationRoute.name, initialChildren: children);

  static const String name = 'NavigationRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i5.NavigationScreen();
    },
  );
}

/// generated route for
/// [_i6.NotificationScreen]
class NotificationRoute extends _i16.PageRouteInfo<void> {
  const NotificationRoute({List<_i16.PageRouteInfo>? children})
    : super(NotificationRoute.name, initialChildren: children);

  static const String name = 'NotificationRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i6.NotificationScreen();
    },
  );
}

/// generated route for
/// [_i7.OnboardingScreen]
class OnboardingRoute extends _i16.PageRouteInfo<void> {
  const OnboardingRoute({List<_i16.PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i7.OnboardingScreen();
    },
  );
}

/// generated route for
/// [_i8.PersonalInformationScreen]
class PersonalInformationRoute extends _i16.PageRouteInfo<void> {
  const PersonalInformationRoute({List<_i16.PageRouteInfo>? children})
    : super(PersonalInformationRoute.name, initialChildren: children);

  static const String name = 'PersonalInformationRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i8.PersonalInformationScreen();
    },
  );
}

/// generated route for
/// [_i9.PrivacyPolicyScreen]
class PrivacyPolicyRoute extends _i16.PageRouteInfo<void> {
  const PrivacyPolicyRoute({List<_i16.PageRouteInfo>? children})
    : super(PrivacyPolicyRoute.name, initialChildren: children);

  static const String name = 'PrivacyPolicyRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i9.PrivacyPolicyScreen();
    },
  );
}

/// generated route for
/// [_i10.ResetPasswordScreen]
class ResetPasswordRoute extends _i16.PageRouteInfo<ResetPasswordRouteArgs> {
  ResetPasswordRoute({
    _i17.Key? key,
    required String verificationToken,
    required String email,
    List<_i16.PageRouteInfo>? children,
  }) : super(
         ResetPasswordRoute.name,
         args: ResetPasswordRouteArgs(
           key: key,
           verificationToken: verificationToken,
           email: email,
         ),
         initialChildren: children,
       );

  static const String name = 'ResetPasswordRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ResetPasswordRouteArgs>();
      return _i10.ResetPasswordScreen(
        key: args.key,
        verificationToken: args.verificationToken,
        email: args.email,
      );
    },
  );
}

class ResetPasswordRouteArgs {
  const ResetPasswordRouteArgs({
    this.key,
    required this.verificationToken,
    required this.email,
  });

  final _i17.Key? key;

  final String verificationToken;

  final String email;

  @override
  String toString() {
    return 'ResetPasswordRouteArgs{key: $key, verificationToken: $verificationToken, email: $email}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ResetPasswordRouteArgs) return false;
    return key == other.key &&
        verificationToken == other.verificationToken &&
        email == other.email;
  }

  @override
  int get hashCode =>
      key.hashCode ^ verificationToken.hashCode ^ email.hashCode;
}

/// generated route for
/// [_i11.ScheduleBookingScreen]
class ScheduleBookingRoute extends _i16.PageRouteInfo<void> {
  const ScheduleBookingRoute({List<_i16.PageRouteInfo>? children})
    : super(ScheduleBookingRoute.name, initialChildren: children);

  static const String name = 'ScheduleBookingRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i11.ScheduleBookingScreen();
    },
  );
}

/// generated route for
/// [_i12.SendOtpScreen]
class SendOtpRoute extends _i16.PageRouteInfo<SendOtpRouteArgs> {
  SendOtpRoute({
    _i17.Key? key,
    required dynamic Function({required String email, required String token})
    onSuccess,
    required String username,
    bool showSendToField = false,
    List<_i16.PageRouteInfo>? children,
  }) : super(
         SendOtpRoute.name,
         args: SendOtpRouteArgs(
           key: key,
           onSuccess: onSuccess,
           username: username,
           showSendToField: showSendToField,
         ),
         initialChildren: children,
       );

  static const String name = 'SendOtpRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SendOtpRouteArgs>();
      return _i12.SendOtpScreen(
        key: args.key,
        onSuccess: args.onSuccess,
        username: args.username,
        showSendToField: args.showSendToField,
      );
    },
  );
}

class SendOtpRouteArgs {
  const SendOtpRouteArgs({
    this.key,
    required this.onSuccess,
    required this.username,
    this.showSendToField = false,
  });

  final _i17.Key? key;

  final dynamic Function({required String email, required String token})
  onSuccess;

  final String username;

  final bool showSendToField;

  @override
  String toString() {
    return 'SendOtpRouteArgs{key: $key, onSuccess: $onSuccess, username: $username, showSendToField: $showSendToField}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SendOtpRouteArgs) return false;
    return key == other.key &&
        username == other.username &&
        showSendToField == other.showSendToField;
  }

  @override
  int get hashCode =>
      key.hashCode ^ username.hashCode ^ showSendToField.hashCode;
}

/// generated route for
/// [_i13.SignUpScreen]
class SignUpRoute extends _i16.PageRouteInfo<void> {
  const SignUpRoute({List<_i16.PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i13.SignUpScreen();
    },
  );
}

/// generated route for
/// [_i14.SplashScreen]
class SplashRoute extends _i16.PageRouteInfo<void> {
  const SplashRoute({List<_i16.PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i14.SplashScreen();
    },
  );
}

/// generated route for
/// [_i15.TermsOfUseScreen]
class TermsOfUseRoute extends _i16.PageRouteInfo<void> {
  const TermsOfUseRoute({List<_i16.PageRouteInfo>? children})
    : super(TermsOfUseRoute.name, initialChildren: children);

  static const String name = 'TermsOfUseRoute';

  static _i16.PageInfo page = _i16.PageInfo(
    name,
    builder: (data) {
      return const _i15.TermsOfUseScreen();
    },
  );
}
