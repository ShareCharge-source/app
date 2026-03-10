import 'package:equatable/equatable.dart';
import 'package:mygarage/coreFeature/faq/model/faq_model.dart';

class FaqState extends Equatable {
  final List<FaqModel> faqList;
  final bool isLoading;

  const FaqState({this.faqList = const [], this.isLoading = false});

  FaqState copyWith({List<FaqModel>? faqList, bool? isLoading}) {
    return FaqState(faqList: faqList ?? this.faqList, isLoading: isLoading ?? this.isLoading);
  }

  @override
  List<Object?> get props => [faqList, isLoading];
}
