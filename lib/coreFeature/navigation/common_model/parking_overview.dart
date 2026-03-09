/*
 * @Author: Km Muzahid
 * @Date: 2026-03-07 14:12:26
 * @Email: km.muzahid@gmail.com
 */
class ParkingOverviewModel {
  final int allActiveSession;
  final int allPendingSession;
  final double totalEarningForthisMonths;
  final int activeSpaces;
  final int totalSpaces;

  ParkingOverviewModel({
    required this.allActiveSession,
    required this.allPendingSession,
    required this.totalEarningForthisMonths,
    required this.activeSpaces,
    required this.totalSpaces,
  });

  factory ParkingOverviewModel.fromJson(Map<String, dynamic> json) {
    return ParkingOverviewModel(
      allActiveSession: json['allActiveSession'] ?? 0,
      allPendingSession: json['allPendingSession'] ?? 0,
      totalEarningForthisMonths: json['totalEarningForthisMonths']?.toDouble() ?? 0,
      activeSpaces: json['activeSpaces'] ?? 0,
      totalSpaces: json['totalSpaces'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'allActiveSession': allActiveSession,
      'allPendingSession': allPendingSession,
      'totalEarningForthisMonths': totalEarningForthisMonths,
      'activeSpaces': activeSpaces,
      'totalSpaces': totalSpaces,
    };
  }

  ParkingOverviewModel copyWith({
    int? allActiveSession,
    int? allPendingSession,
    double? totalEarningForthisMonths,
    int? activeSpaces,
    int? totalSpaces,
  }) {
    return ParkingOverviewModel(
      allActiveSession: allActiveSession ?? this.allActiveSession,
      allPendingSession: allPendingSession ?? this.allPendingSession,
      totalEarningForthisMonths: totalEarningForthisMonths ?? this.totalEarningForthisMonths,
      activeSpaces: activeSpaces ?? this.activeSpaces,
      totalSpaces: totalSpaces ?? this.totalSpaces,
    );
  }
}
