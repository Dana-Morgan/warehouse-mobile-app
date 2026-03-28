import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:warehouse_pro/controllers/warehouse_form_controller.dart';
import '../../../controllers/submit_form_controller.dart';
import '../../widgets/form_text_field.dart';
import '../../widgets/form_toggle.dart';

class AddWarehouseForm extends ConsumerStatefulWidget {
  final Map<String, dynamic>? buildingData;
  const AddWarehouseForm({super.key, this.buildingData});

  @override
  ConsumerState<AddWarehouseForm> createState() => _AddWarehouseFormState();
}

class _AddWarehouseFormState extends ConsumerState<AddWarehouseForm> {
  late final TextEditingController internalNotesController;
  late final TextEditingController monthlyRentController;

  @override
  void initState() {
    super.initState();

    internalNotesController = TextEditingController();
    monthlyRentController = TextEditingController();

    print("widget.buildingData: ${widget.buildingData}");
    Future.microtask(() {
      final controller = ref.read(warehouseFormControllerProvider.notifier);
      controller.initializeWithBuilding(
        buildingId: widget.buildingData?['id'] ?? '',
        buildingName: widget.buildingData?['name'] ?? '',
        buildingImageUrl: widget.buildingData?['imageUrl'] ?? '',
      );
    });
  }

  @override
  void dispose() {
    internalNotesController.dispose();
    monthlyRentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<SubmitFormState?>(submitFormControllerProvider, (
      previous,
      next,
    ) {
      if (next is Success) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(next.message ?? "Success!"),
              backgroundColor: Colors.green,
            ),
          );
          internalNotesController.clear();
          monthlyRentController.clear();
          ref.read(submitFormControllerProvider.notifier).reset();
        });
      }

      if (next is ErrorState) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Something went wrong"),
              backgroundColor: Colors.red,
            ),
          );
        });
      }
    });
    final formState = ref.watch(warehouseFormControllerProvider);

    final buildingName = widget.buildingData?['name'] ?? "Building Name";
    final buildingAddress =
        widget.buildingData?['address'] ?? "Building Address";
    final buildingImage = widget.buildingData?['imageUrl'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          // Building Info Card
          Container(
            height: 100,
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "CURRENT BUILDING",
                          style: TextStyle(color: Colors.blue, fontSize: 12),
                        ),
                        Text(
                          buildingName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          buildingAddress,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    child: buildingImage != null && buildingImage.isNotEmpty
                        ? (buildingImage.startsWith('http')
                              ? Image.network(
                                  buildingImage,
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover,
                                )
                              : Image.file(
                                  File(buildingImage),
                                  height: 100,
                                  width: 100,
                                  fit: BoxFit.cover,
                                ))
                        : Container(
                            height: 100,
                            width: 100,
                            color: Colors.grey[300],
                            child: const Icon(Icons.image, color: Colors.white),
                          ),
                  ),
                ],
              ),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "WAREHOUSE DETAILS",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 1,
                  ),
                ),
              ),
              CustomTextField(
                label: "Internal Notes",
                hintText:
                    "e.g. Near the main loading dock, recently renovated flooring...",
                maxLines: 3,
                controller: internalNotesController,
                onChanged: (val) =>
                    ref
                            .read(warehouseFormControllerProvider.notifier)
                            .internalNotes =
                        val,
              ),
              CustomToggleTile(
                title: "Assign Tenant Now",
                icon: Icons.person_add_alt_1,
                value: formState.assignedToTenant,
                onChanged: (val) =>
                    ref
                            .read(warehouseFormControllerProvider.notifier)
                            .assignedToTenant =
                        val,
              ),
            ],
          ),

          if (formState.assignedToTenant)
            CustomTextField(
              label: "Tenant Name",
              hintText: "e.g. Global Freight Solutions",
              onChanged: (val) =>
                  ref.read(warehouseFormControllerProvider.notifier).userId =
                      val,
            ),

          CustomTextField(
            label: "Monthly Rent",
            hintText: "e.g. 4500",
            controller: monthlyRentController,
            errorText: formState.monthlyRentError,
            onChanged: (val) {
              final rent = val.isEmpty ? null : double.tryParse(val);
              ref.read(warehouseFormControllerProvider.notifier).monthlyRent =
                  rent;
            },
          ),

          const SizedBox(height: 200),
        ],
      ),
    );
  }
}
