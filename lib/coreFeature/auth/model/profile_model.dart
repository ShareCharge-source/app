class ProfileModel {
  final bool isStripeConnectedAccount;
  final String id;
  final String profile;
  final String fullName;
  final String email;
  final String role;
  final bool isActive;
  final bool isDeleted;
  final bool isVerified;
  final int adminCommission;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String phone;
  final int v;
  final String? stripeConnectedDashboardUrl;

  ProfileModel({
    required this.isStripeConnectedAccount,
    required this.id,
    required this.profile,
    required this.fullName,
    required this.email,
    required this.role,
    required this.isActive,
    required this.isDeleted,
    required this.isVerified,
    required this.adminCommission,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    this.stripeConnectedDashboardUrl,
    required this.phone,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      isStripeConnectedAccount: json['isStripeConnectedAccount'] ?? false,
      id: json['_id'] ?? '',
      profile: json['profile'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      isActive: json['isActive'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      isVerified: json['isVerified'] ?? false,
      adminCommission: json['adminComission'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'] ?? 0,
      stripeConnectedDashboardUrl: json['stripeConnectedDashboardUrl']?.toString(),
      phone: json['phone'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isStripeConnectedAccount': isStripeConnectedAccount,
      '_id': id,
      'profile': profile,
      'fullName': fullName,
      'email': email,
      'role': role,
      'isActive': isActive,
      'isDeleted': isDeleted,
      'isVerified': isVerified,
      'adminComission': adminCommission,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      '__v': v,
      'stripeConnectedDashboardUrl': stripeConnectedDashboardUrl,
      'phone': phone,
    };
  }
}
