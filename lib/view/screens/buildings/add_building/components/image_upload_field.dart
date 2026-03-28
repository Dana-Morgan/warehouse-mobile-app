import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../controllers/building_form_controller.dart';

class ImageUploadField extends ConsumerWidget {
  final void Function(String)? onChanged;
  final String? errorText;

  const ImageUploadField({super.key, this.onChanged, this.errorText});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buildingFormControllerProvider);

    return GestureDetector(
      onTap: () async {
        final picker = ImagePicker();
        final pickedFile = await picker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 800,
          maxHeight: 800,
        );

        if (pickedFile != null) {
          ref
              .read(buildingFormControllerProvider.notifier)
              .setImage(pickedFile.path);

          if (onChanged != null) onChanged!(pickedFile.path);
        }
      },
      child: Container(
        height: 200,
        width: 380,
        decoration: BoxDecoration(
          border: Border.all(
            color: errorText != null ? Colors.red : Colors.grey,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey[100],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (state.imageUrl.isEmpty)
                const Icon(Icons.camera_alt_outlined, size: 30)
              else
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    File(state.imageUrl),
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(height: 12),
              Text(
                state.imageUrl.isEmpty
                    ? "Upload Building Photo"
                    : "Change Building Photo",
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                ),
              ),
              if (errorText != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    errorText!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
