
import 'package:tikweb_assessment/core/errors/app_exceptions.dart';
import 'package:tikweb_assessment/domain/repositories/repository_repository.dart';
import '../../core/network/network_info.dart';
import '../../domain/entities/repository_entity.dart';
import '../datasources/local_data_source.dart';
import '../datasources/remote_data_source.dart';

class RepositoryRepositoryImpl implements RepositoryRepository {
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  RepositoryRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<List<RepositoryEntity>> fetchRepositories(
    String query,
    int page,
  ) async {
    if (await networkInfo.isConnected) {
      final repos = await remoteDataSource.fetchRepositories(query, page);
      if (page == 1) await localDataSource.cacheRepositories(repos);
      return repos;
    } else {
      if (page == 1) {
        final cache = await localDataSource.getCachedRepositories();
        if (cache.isNotEmpty) return cache;
      }
      throw NetworkException();
    }
  }
}
