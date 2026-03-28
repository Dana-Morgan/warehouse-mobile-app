import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  //
  // final buildingRepo = BuildingRepository();
  //
  // try {
  //   final buildings = await buildingRepo.fetchBuildings();
  //
  //   for (var building in buildings) {
  //     print('✅✅');
  //     print('id: ${building.id}');
  //     print('name: ${building.name}');
  //     print('address: ${building.address}');
  //     print('image URL: ${building.imageUrl}');
  //     print('Activity: ${building.activity}');
  //     print('occupancy: ${building.occupancy}');
  //   }
  // } catch (e) {
  //   print('Error fetching buildings: $e');
  // }

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Warehouse-Pro App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: appRouter,
    );
  }
}
