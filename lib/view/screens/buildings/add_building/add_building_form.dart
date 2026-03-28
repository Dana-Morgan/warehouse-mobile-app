import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../controllers/building_form_controller.dart';
import '../../../widgets/form_toggle.dart';
import '../../../widgets/form_text_field.dart';
import 'components/image_upload_field.dart';
import 'package:warehouse_pro/controllers/submit_form_controller.dart';

class AddBuildingForm extends ConsumerStatefulWidget {
  const AddBuildingForm({super.key});

  @override
  ConsumerState<AddBuildingForm> createState() => _AddBuildingFormState();
}

class _AddBuildingFormState extends ConsumerState<AddBuildingForm> {
  late final TextEditingController nameController;
  late final TextEditingController addressController;
  late final TextEditingController notesController;

  @override
  void initState() {
    super.initState();

    final formState = ref.read(buildingFormControllerProvider);

    nameController = TextEditingController(text: formState.name);
    addressController = TextEditingController(text: formState.address);
    notesController = TextEditingController(text: formState.notes);
  }

  void clearControllers() {
    nameController.clear();
    addressController.clear();
    notesController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(buildingFormControllerProvider);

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

          ref.read(buildingFormControllerProvider.notifier).reset();
          clearControllers();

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

    return SingleChildScrollView(
      child: Column(
        children: [
          ImageUploadField(
            onChanged: (url) =>
                ref.read(buildingFormControllerProvider.notifier).setImage(url),
            errorText: formState.imageError,
          ),

          CustomTextField(
            label: "Building Name",
            hintText: "e.g. Northside Logistics Hub",
            controller: nameController,
            onChanged: (val) =>
                ref.read(buildingFormControllerProvider.notifier).name = val,
            errorText: formState.nameError,
          ),

          CustomTextField(
            label: "Street Address",
            hintText: "e.g. 123 Warehouse Dr.",
            controller: addressController,
            onChanged: (val) =>
                ref.read(buildingFormControllerProvider.notifier).address = val,
            errorText: formState.addressError,
          ),

          CustomToggleTile(
            title: "Active Status",
            subtitle: "Building is available for rentals",
            icon: Icons.person_add_alt_1,
            value: formState.isActive,
            onChanged: (val) =>
                ref.read(buildingFormControllerProvider.notifier).active = val,
          ),

          CustomTextField(
            label: "Notes",
            hintText: "Enter access codes or security info...",
            controller: notesController,
            maxLines: 5,
            onChanged: (val) =>
                ref.read(buildingFormControllerProvider.notifier).notes = val,
          ),
          SizedBox(height: 25),
        ],
      ),
    );
  }
}
