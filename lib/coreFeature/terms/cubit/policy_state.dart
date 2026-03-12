/*
 * @Author: Km Muzahid
 * @Date: 2026-03-05 12:04:03
 * @Email: km.muzahid@gmail.com
 */
import 'package:equatable/equatable.dart';

class PolicyState extends Equatable {
  final bool isLoading;
  final String? privacyPolicy;
  final String? termsAndConditions;
  final String? aboutUs;
  const PolicyState({
    this.isLoading = false,
    this.privacyPolicy,
    this.termsAndConditions,
    this.aboutUs,
  });
  @override
  List<Object?> get props => [isLoading, privacyPolicy, termsAndConditions, aboutUs];
  PolicyState copyWith({
    bool? isLoading,
    String? privacyPolicy,
    String? termsAndConditions,
    String? aboutUs,
  }) {
    return PolicyState(
      isLoading: isLoading ?? this.isLoading,
      privacyPolicy: privacyPolicy ?? this.privacyPolicy,
      termsAndConditions: termsAndConditions ?? this.termsAndConditions,
      aboutUs: aboutUs ?? this.aboutUs,
    );
  }
}
