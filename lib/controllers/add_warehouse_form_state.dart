class WarehouseFormState {
  final String internalNotes;
  final bool assignedToTenant;
  final String? userId;
  final double? monthlyRent;
  final String? monthlyRentError;
  final String buildingId;
  final String buildingName;
  final String buildingImageUrl;

  const WarehouseFormState({
    this.internalNotes = '',
    this.assignedToTenant = false,
    this.userId,
    this.monthlyRent,
    this.monthlyRentError,
    this.buildingId = '',
    this.buildingName = '',
    this.buildingImageUrl = '',
  });

  WarehouseFormState copyWith({
    String? internalNotes,
    bool? assignedToTenant,
    String? userId,
    double? monthlyRent,
    String? buildingId,
    String? buildingName,
    String? buildingImageUrl,
    Object? monthlyRentError = _noChange,
  }) {
    return WarehouseFormState(
      internalNotes: internalNotes ?? this.internalNotes,
      assignedToTenant: assignedToTenant ?? this.assignedToTenant,
      userId: userId ?? this.userId,
      monthlyRent: monthlyRent ?? this.monthlyRent,
      buildingId: buildingId ?? this.buildingId,
      buildingName: buildingName ?? this.buildingName,
      buildingImageUrl: buildingImageUrl ?? this.buildingImageUrl,
      monthlyRentError: monthlyRentError == _noChange
          ? this.monthlyRentError
          : monthlyRentError as String?,
    );
  }

  static const _noChange = Object();
}
