class BuildingFormState {
  final String id;
  final String name;
  final String address;
  final String notes;
  final bool isActive;
  final String imageUrl;
  final String? nameError;
  final String? addressError;
  final String? imageError;

  const BuildingFormState({
    this.id = '',
    this.name = '',
    this.address = '',
    this.notes = '',
    this.imageUrl = '',
    this.isActive = true,
    this.nameError,
    this.addressError,
    this.imageError,
  });

  BuildingFormState copyWith({
    String? id,
    String? name,
    String? address,
    String? notes,
    String? imageUrl,
    bool? isActive,
    Object? nameError = _noChange,
    Object? addressError = _noChange,
    Object? imageError = _noChange,
  }) {
    return BuildingFormState(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      nameError: nameError == _noChange ? this.nameError : nameError as String?,
      addressError: addressError == _noChange
          ? this.addressError
          : addressError as String?,
      imageError: imageError == _noChange
          ? this.imageError
          : imageError as String?,
    );
  }

  static const _noChange = Object();
}
