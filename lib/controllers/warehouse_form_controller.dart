import 'dart:ui';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:warehouse_pro/controllers/submit_form_controller.dart';
import '../models/warehouse_model.dart';
import '../providers/warehouse_repository_provider.dart';
import 'add_warehouse_form_state.dart';

part 'warehouse_form_controller.g.dart';

@riverpod
class WarehouseFormController extends _$WarehouseFormController {
  @override
  WarehouseFormState build() {
    return const WarehouseFormState();
  }

  set internalNotes(String value) {
    state = state.copyWith(internalNotes: value);
  }

  set assignedToTenant(bool value) {
    state = state.copyWith(assignedToTenant: value);
  }

  set userId(String value) {
    state = state.copyWith(userId: value);
  }

  set monthlyRent(double? value) {
    state = state.copyWith(monthlyRent: value, monthlyRentError: null);
  }

  set buildingId(String value) {
    state = state.copyWith(buildingId: value);
  }

  set buildingName(String value) {
    state = state.copyWith(buildingName: value);
  }

  set buildingImageUrl(String value) {
    state = state.copyWith(buildingImageUrl: value);
  }

  void initializeWithBuilding({
    required String buildingId,
    required String buildingName,
    required String buildingImageUrl,
  }) {
    state = state.copyWith(
      buildingId: buildingId,
      buildingName: buildingName,
      buildingImageUrl: buildingImageUrl,
    );
  }

  void resetFormOnly() {
    state = state.copyWith(
      internalNotes: '',
      assignedToTenant: false,
      monthlyRent: null,
      monthlyRentError: null,
      userId: null,
    );
  }

  void resetAll() {
    state = const WarehouseFormState();
  }

  Future<void> submit({VoidCallback? onSuccess}) async {
    try {
      if (state.monthlyRent == null || state.monthlyRent! <= 0) {
        state = state.copyWith(monthlyRentError: 'Enter valid rent');
        return;
      }

      if (state.buildingId.isEmpty) {
        print("❌❌❌ Building ID is empty!");
        return;
      }

      final repo = ref.read(warehouseRepositoryProvider);

      await ref
          .read(submitFormControllerProvider.notifier)
          .submit(
            () async {
              final warehouse = Warehouse(
                id: '',
                buildingId: state.buildingId,
                monthlyRent: state.monthlyRent!,
                internalNotes: state.internalNotes,
                assignedToTenant: state.assignedToTenant,
                userId: state.userId,
              );
              await repo.addWarehouse(warehouse);
              if (onSuccess != null) onSuccess();
            },
            "Creating warehouse...",
            "Warehouse created successfully",
          );
    } catch (e, st) {
      print("❌❌ Failed to submit warehouse: $e");
      print(st);
    }
  }
}
