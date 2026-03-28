import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../models/building_model.dart';

class BuildingRepository {
  final FirebaseFirestore _firestore;

  BuildingRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final String _collection = 'buildings';

  Future<List<Building>> fetchBuildings() async {
    final snapshot = await _firestore
        .collection(_collection)
        .where('isDeleted', isEqualTo: false)
        .get();
    return snapshot.docs
        .map((doc) => Building.fromMap(doc.data(), doc.id))
        .toList();
  }

  Future<String> uploadImage(File imageFile) async {
    final storageRef = FirebaseStorage.instance.ref();
    final fileName = 'buildings/${DateTime.now().millisecondsSinceEpoch}.jpg';
    final imageRef = storageRef.child(fileName);

    await imageRef.putFile(imageFile);
    return await imageRef.getDownloadURL();
  }

  Future<Building> addBuilding(Building building, {File? imageFile}) async {
    String imageUrl = building.imageUrl;

    if (imageFile != null) {
      imageUrl = await uploadImage(imageFile);
    }

    final counterRef = _firestore.collection('counters').doc('buildings');

    late Building updatedBuilding;

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(counterRef);
      int currentId;

      if (!snapshot.exists) {
        currentId = 1;
        transaction.set(counterRef, {'count': currentId});
      } else {
        currentId = (snapshot.data()?['count'] as int) + 1;
        transaction.update(counterRef, {'count': currentId});
      }

      updatedBuilding = building.copyWith(
        id: currentId.toString(),
        imageUrl: imageUrl,
      );

      transaction.set(
        _firestore.collection(_collection).doc(currentId.toString()),
        updatedBuilding.toMap(),
      );
    });

    return updatedBuilding; // هادي صح
  }

  Future<void> deleteBuilding(String id) async {
    await _firestore.collection(_collection).doc(id).update({
      'isDeleted': true,
    });
  }

  Future<void> updateBuilding(Building building) async {
    await _firestore
        .collection(_collection)
        .doc(building.id)
        .update(building.toMap());
  }
}
