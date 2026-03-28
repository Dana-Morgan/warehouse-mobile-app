import 'dart:io';
import 'dart:ui';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/building_model.dart';
import '../providers/building_repository_provider.dart';
import 'add_building_form_state.dart';
import 'submit_form_controller.dart';

part 'building_form_controller.g.dart';

@riverpod
class BuildingFormController extends _$BuildingFormController {
  @override
  BuildingFormState build() {
    return const BuildingFormState();
  }

  set name(String value) {
    state = state.copyWith(name: value, nameError: null);
  }

  set address(String value) {
    state = state.copyWith(address: value, addressError: null);
  }

  set notes(String value) {
    state = state.copyWith(notes: value);
  }

  set active(bool value) {
    state = state.copyWith(isActive: value);
  }

  void setImage(String path) {
    state = state.copyWith(imageUrl: path, imageError: null);
  }

  void reset() {
    state = const BuildingFormState();
  }

  Future<void> submit({VoidCallback? onSuccess}) async {
    try {
      final nameError = state.name.isEmpty ? 'Name is required' : null;
      final addressError = state.address.isEmpty ? 'Address is required' : null;
      final imageError = state.imageUrl.isEmpty
          ? 'Please upload a building photo'
          : null;

      if (nameError != null || addressError != null || imageError != null) {
        state = state.copyWith(
          nameError: nameError,
          addressError: addressError,
          imageError: imageError,
        );
        return;
      }

      final repo = ref.read(buildingRepositoryProvider);

      await ref
          .read(submitFormControllerProvider.notifier)
          .submit(
            () async {
              final buildingToCreate = Building(
                id: '',
                name: state.name,
                address: state.address,
                imageUrl: state.imageUrl,
                activity: state.isActive,
                notes: state.notes,
                occupancy: 0,
              );

              final createdBuilding = await repo.addBuilding(
                buildingToCreate,
                imageFile: File(state.imageUrl),
              );

              state = state.copyWith(id: createdBuilding.id);
              print("✅✅ Building created with ID: ${createdBuilding.id}");
              if (onSuccess != null) onSuccess();
            },
            "Creating building...",
            "Building created successfully",
          );
    } catch (e, st) {
      print("❌❌ Failed to submit warehouse: $e");
      print(st);
    }
  }
}
