/*
 * @Author: Km Muzahid
 * @Date: 2026-01-07 12:29:06
 * @Email: km.muzahid@gmail.com
 */

// String _domain = 'http://10.10.7.65:5000';
String _domain = 'https://humayon5000.binarybards.online';
String _baseUrl = '$_domain/api/v1';

class ApiEndPoint {
  ApiEndPoint._();

  static final ApiEndPoint instance = ApiEndPoint._();

  String get domain => _domain;

  String get baseUrl => _baseUrl;
  final String refreshTokenEndpoint = '$_baseUrl/auth/refresh-token';
  final String login = '$_baseUrl/auth/login';
  final String changePassword = '$_baseUrl/auth/change-password';
  final String resendOtp = '$_baseUrl/auth/resend-otp';
  final String createUser = '$_baseUrl/users/create';
  final String verifyOtp = '$_baseUrl/users/verify-otp';
  final String forgotPasswordOtp = '$_baseUrl/auth/forgot-password-otp';
  final String resetPassword = '$_baseUrl/auth/forgot-password-reset';

  final String getProfile = '$_baseUrl/user/profile';
  final String privacyPolicy = '$_baseUrl/setting';
  final String termsAndConditions = '$_baseUrl/setting';

  final String logout = '$_baseUrl/auth/logout';

  final String deleteAccount = '$_baseUrl/user/delete-account';

  //share charge
  //parking owner
  final String createSpace = '$_baseUrl/parking-place/create';
  final String myProfile = '$_baseUrl/users/my-profile';

  final String createStripeAccount = '$_baseUrl/payment/create-stripe-account';
  final String parkingOverview =
      '$_baseUrl/booking-parking-place/owner-overview';
  final String parkingPlaceUser = '$_baseUrl/parking-place/user';
  final String parkingPlaceActiveDeactive =
      '$_baseUrl/parking-place/active/deactive';
  final String ownerBookingList = '$_baseUrl/booking-parking-place/owner';
  final String updateMyProfile = '$_baseUrl/users/update-my-profile';
  final String bookingAcceptCancel =
      '$_baseUrl/booking-parking-place/accept/cancel';

  //faq
  final String faq = '$_baseUrl/faq';
  final String allParkingPlaces = '$_baseUrl/parking-place';
  final String booking = '$_baseUrl/booking-parking-place/create';
  final String userByBookingDate =
      '$_baseUrl/booking-parking-place/user-by-booking-date';
  final String userBookings = '$_baseUrl/booking-parking-place/user';
  final String payment = '$_baseUrl/payment/add-payment';
  final String notification = '$_baseUrl/notification';
  final String notificationRead = '$_baseUrl/notification/read';
  final String notificationAllRead = '$_baseUrl/notification/all-read';
  final String spentHistory = '$_baseUrl/payment/spent-history';

  final String reviews = '$_baseUrl/review-rating';
  final String postReview = '$_baseUrl/review-rating/create-review-rating';
}
