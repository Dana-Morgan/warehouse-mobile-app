class Warehouse {
  final String id;
  final String buildingId;
  final String internalNotes;
  final bool assignedToTenant;
  final double monthlyRent;
  final String? userId;

  const Warehouse({
    required this.id,
    required this.buildingId,
    this.internalNotes = '',
    this.assignedToTenant = false,
    required this.monthlyRent,
    this.userId,
  });

  Warehouse copyWith({
    String? id,
    String? buildingId,
    String? internalNotes,
    bool? assignedToTenant,
    String? userId,
    double? monthlyRent,
  }) {
    return Warehouse(
      id: id ?? this.id,
      buildingId: buildingId ?? this.buildingId,
      internalNotes: internalNotes ?? this.internalNotes,
      assignedToTenant: assignedToTenant ?? this.assignedToTenant,
      userId: userId ?? this.userId,
      monthlyRent: monthlyRent ?? this.monthlyRent,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'buildingId': buildingId,
      'internalNotes': internalNotes,
      'assignedToTenant': assignedToTenant,
      'monthlyRent': monthlyRent,
      'userId': userId,
    };
  }

  factory Warehouse.fromMap(Map<String, dynamic> map, String id) {
    return Warehouse(
      id: id,
      buildingId: map['buildingId'] as String? ?? '',
      internalNotes: map['internalNotes'] as String? ?? '',
      assignedToTenant: map['assignedToTenant'] as bool? ?? false,
      monthlyRent: (map['monthlyRent'] as num?)?.toDouble() ?? 0,
      userId: map['userId'] as String?,
    );
  }
}
