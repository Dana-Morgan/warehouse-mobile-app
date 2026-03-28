import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:warehouse_pro/models/warehouse_model.dart';

class WarehouseRepository {
  final FirebaseFirestore _firestore;

  WarehouseRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final String _collection = 'warehouse';

  Future<void> addWarehouse(Warehouse warehouse) async {
    final buildingRef = _firestore
        .collection('buildings')
        .doc(warehouse.buildingId);

    final buildingSnap = await buildingRef.get();
    if (!buildingSnap.exists) {
      throw Exception("Building ${warehouse.buildingId} does not exist!");
    }

    final currentUnits = buildingSnap.data()?['units'] ?? 0;
    final newUnits = currentUnits + 1;

    final warehouseId = "WH-B${warehouse.buildingId}-$newUnits";
    final data = warehouse.copyWith(id: warehouseId).toMap();

    await _firestore.collection(_collection).doc(warehouseId).set(data);

    await buildingRef.update({'units': newUnits});
  }

  Future<Map<String, dynamic>> getWarehouseInitialInfo(
    String buildingId,
  ) async {
    final building = _firestore.collection('buildings').doc(buildingId);

    return await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(building);

      final currentUnits = snapshot.data()?['units'] ?? 0;
      final newUnits = currentUnits + 1;

      final warehouseId = "WH-B$buildingId-$newUnits";

      return {'buildingId': buildingId, 'warehouseId': warehouseId};
    });
  }

  Future<void> deleteWarehouse(String id) async {
    await _firestore.collection(_collection).doc(id).update({
      'isDeleted': true,
    });
  }

  Future<void> updateWarehouse(Warehouse warehouse) async {
    await _firestore
        .collection(_collection)
        .doc(warehouse.id)
        .update(warehouse.toMap());
  }
}
