class Building {
  final String id;
  final String name;
  final String address;
  final String imageUrl;
  final bool activity;
  final double occupancy;
  final String notes;
  final bool isDeleted;
  final int units;

  const Building({
    required this.id,
    required this.name,
    required this.address,
    required this.imageUrl,
    this.activity = false,
    this.notes = '',
    this.occupancy = 0,
    this.isDeleted = false,
    this.units = 0,
  });

  Building copyWith({
    String? id,
    String? name,
    String? address,
    String? imageUrl,
    String? notes,
    bool? activity,
    double? occupancy,
    bool? isDeleted,
    int? units,
  }) {
    return Building(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      imageUrl: imageUrl ?? this.imageUrl,
      activity: activity ?? this.activity,
      occupancy: occupancy ?? this.occupancy,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      units: units ?? this.units,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'imageUrl': imageUrl,
      'activity': activity,
      'occupancy': occupancy,
      'notes': notes,
      'isDeleted': isDeleted,
      'units': units,
    };
  }

  factory Building.fromMap(Map<String, dynamic> map, String id) {
    return Building(
      id: id,
      name: map['name'] as String? ?? '',
      address: map['address'] as String? ?? '',
      imageUrl: map['imageUrl'] as String? ?? '',
      notes: map['notes'] as String? ?? '',
      activity: map['activity'] as bool? ?? false,
      occupancy: (map['occupancy'] as num?)?.toDouble() ?? 0,
      isDeleted: map['isDeleted'] as bool? ?? false,
      units: (map['units'] as num?)?.toInt() ?? 0,
    );
  }
}
