import 'package:equatable/equatable.dart';
import 'package:mygarage/features/custom_google_map/model/place_details.dart';

class AddSpaceState extends Equatable {
  final PlaceDetails? selectedAddress;
  final bool isLoading;
  final List<String> images;
  final bool isAvailable;
  const AddSpaceState({
    this.selectedAddress,
    this.isLoading = false,
    this.images = const [],
    this.isAvailable = true,
  });

  AddSpaceState copyWith({
    PlaceDetails? selectedAddress,
    bool? isLoading,
    List<String>? images,
    bool? isAvailable,
  }) {
    return AddSpaceState(
      selectedAddress: selectedAddress ?? this.selectedAddress,
      isLoading: isLoading ?? this.isLoading,
      images: images ?? this.images,
      isAvailable: isAvailable ?? this.isAvailable
    );
  }

  @override
  List<Object?> get props => [selectedAddress, isLoading, images, isAvailable];
}
