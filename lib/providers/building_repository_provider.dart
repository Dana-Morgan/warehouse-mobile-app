import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/building_repository.dart';

final buildingRepositoryProvider = Provider<BuildingRepository>((ref) {
  return BuildingRepository();
});
