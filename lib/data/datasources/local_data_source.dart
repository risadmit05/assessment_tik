// data/datasources/local_data_source.dart
import 'package:hive/hive.dart';
import '../models/repository_model.dart';

abstract class LocalDataSource {
  Future<void> cacheRepositories(List<RepositoryModel> repos);
  Future<List<RepositoryModel>> getCachedRepositories();
}

class LocalDataSourceImpl implements LocalDataSource {
  static const _boxName = 'repositoryBox';

  @override
  Future<void> cacheRepositories(List<RepositoryModel> repos) async {
    final box = await Hive.openBox<RepositoryModel>(_boxName);
    await box.clear();
    await box.addAll(repos);
    await box.close();
  }

  @override
  Future<List<RepositoryModel>> getCachedRepositories() async {
    final box = await Hive.openBox<RepositoryModel>(_boxName);
    final repos = box.values.toList();
    await box.close();
    return repos;
  }
}
