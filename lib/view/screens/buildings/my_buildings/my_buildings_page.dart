import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../controllers/buildings_controller.dart';
import '../../../../router.dart';
import 'building_card.dart';

class MyBuildingsPage extends ConsumerWidget {
  const MyBuildingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final buildingsAsync = ref.watch(buildingsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Buildings",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 30,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 30)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () => context.go(ScreenPaths.addBuilding),
        child: Icon(Icons.add, color: Colors.white, size: 30),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: buildingsAsync.when(
          data: (buildings) {
            if (buildings.isEmpty) {
              return Center(child: Text("No buildings found."));
            }
            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: buildings.length,
              itemBuilder: (context, index) {
                final building = buildings[index];
                return BuildingCard(building: building);
              },
            );
          },
          loading: () => Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(child: Text("Error: $error")),
        ),
      ),
    );
  }
}
