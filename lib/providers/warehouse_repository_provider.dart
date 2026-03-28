import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/warehouse_repository.dart';

final warehouseRepositoryProvider = Provider<WarehouseRepository>((ref) {
  return WarehouseRepository();
});
