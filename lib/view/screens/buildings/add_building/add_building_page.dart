import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'components/building_submit_buttons.dart';
import '../../../../router.dart';
import 'add_building_form.dart';

class AddBuildingPage extends StatelessWidget {
  const AddBuildingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Add Building",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 30),
          onPressed: () => context.go(ScreenPaths.myBuildings),
        ),
      ),
      body: SafeArea(child: AddBuildingForm()),
      bottomSheet: Container(
        width: double.infinity,
        height: 150,
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: SubmitButtons(),
      ),
    );
  }
}
