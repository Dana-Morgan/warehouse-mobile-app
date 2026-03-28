import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:warehouse_pro/controllers/warehouse_form_controller.dart';
import '../../../controllers/submit_form_controller.dart';
import '../../../router.dart';

class WarehouseSubmitButtons extends ConsumerWidget {
  const WarehouseSubmitButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final submitState = ref.watch(submitFormControllerProvider);
    final isLoading = submitState is Submitting;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : OutlinedButton.icon(
                  onPressed: () async {
                    await ref
                        .read(warehouseFormControllerProvider.notifier)
                        .submit(
                          onSuccess: () {
                            ref
                                .read(warehouseFormControllerProvider.notifier)
                                .resetFormOnly();
                          },
                        );
                  },
                  icon: const Icon(Icons.add),
                  label: const Text("Save & Add Another"),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: Colors.blue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: isLoading
                ? null
                : () async {
                    await ref
                        .read(warehouseFormControllerProvider.notifier)
                        .submit(
                          onSuccess: () {
                            context.go(ScreenPaths.myBuildings);
                            ref
                                .read(warehouseFormControllerProvider.notifier)
                                .resetAll();
                          },
                        );
                  },
            icon: const Icon(Icons.check),
            label: const Text("Save & Finish"),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
