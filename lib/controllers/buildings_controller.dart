import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/building_model.dart';
import '../providers/building_repository_provider.dart';

part 'buildings_controller.g.dart';

@riverpod
class BuildingsController extends _$BuildingsController {
  @override
  Future<List<Building>> build() async {
    final repo = ref.watch(buildingRepositoryProvider);
    return repo.fetchBuildings();
  }
}
