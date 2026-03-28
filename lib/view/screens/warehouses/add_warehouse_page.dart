import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:warehouse_pro/view/screens/warehouses/add_warehouse_form.dart';
import 'package:warehouse_pro/view/screens/warehouses/warehouse_submit_buttons.dart';
import '../../../../router.dart';

class AddWarehousePage extends StatelessWidget {
  final Map<String, dynamic>? extraData;

  const AddWarehousePage({super.key, this.extraData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Add Warehouse",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 30),
          onPressed: () => context.go(ScreenPaths.myBuildings),
        ),
      ),
      body: SafeArea(child: AddWarehouseForm(buildingData: extraData)),
      bottomSheet: Container(
        width: double.infinity,
        height: 150,
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: WarehouseSubmitButtons(),
      ),
    );
  }
}
