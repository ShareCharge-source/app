import 'package:equatable/equatable.dart';

class AddSpaceState extends Equatable {
  final String selectedAddress;
  final bool isLoading;
  final List<String> images;
  const AddSpaceState({this.selectedAddress = '', this.isLoading = false, this.images = const []});

  AddSpaceState copyWith({String? selectedAddress, bool? isLoading, List<String>? images}) {
    return AddSpaceState(
      selectedAddress: selectedAddress ?? this.selectedAddress,
      isLoading: isLoading ?? this.isLoading,
      images: images ?? this.images,
    );
  }

  @override
  List<Object?> get props => [selectedAddress, isLoading, images];
}
