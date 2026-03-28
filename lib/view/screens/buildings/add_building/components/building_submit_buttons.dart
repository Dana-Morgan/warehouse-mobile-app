import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../controllers/submit_form_controller.dart';
import '../../../../../controllers/building_form_controller.dart';
import '../../../../../router.dart';

class SubmitButtons extends ConsumerWidget {
  const SubmitButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final submitState = ref.watch(submitFormControllerProvider);
    final isLoading = submitState is Submitting;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading
                ? null
                : () async {
                    await ref
                        .read(buildingFormControllerProvider.notifier)
                        .submit(
                          onSuccess: () {
                            final buildingState = ref.read(
                              buildingFormControllerProvider,
                            );

                            if (buildingState.id.isNotEmpty) {
                              context.go(
                                ScreenPaths.addWarehouse,
                                extra: {
                                  'id': buildingState.id,
                                  'address': buildingState.address,
                                  'name': buildingState.name,
                                  'imageUrl': buildingState.imageUrl,
                                },
                              );
                            } else {
                              print(
                                "❌❌ Building ID is empty, wait for creation!",
                              );
                            }
                          },
                        );
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text("Create & Add Warehouses"),
          ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: isLoading
              ? null
              : () async {
                  await ref
                      .read(buildingFormControllerProvider.notifier)
                      .submit();
                },
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text("Create Building Only"),
        ),
      ],
    );
  }
}
