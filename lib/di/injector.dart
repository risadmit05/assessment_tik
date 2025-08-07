// di/injector.dart
import 'package:get_it/get_it.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tikweb_assessment/data/models/repository_model_adapter.dart';

import '../core/network/network_info.dart';
import '../data/datasources/local_data_source.dart';
import '../data/datasources/remote_data_source.dart';

import '../data/repositories_impl/repository_repository_impl.dart';
import '../domain/repositories/repository_repository.dart';
import '../domain/usecases/fetch_repositories.dart';
import '../presentation/blocs/repo_bloc/repo_bloc.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  // Hive init
  await Hive.initFlutter();
  Hive.registerAdapter(RepositoryModelAdapter());

  // External
  getIt.registerLazySingleton(() => http.Client());
  getIt.registerLazySingleton(() => Connectivity());

  // Core
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(getIt()));

  // Data sources
  getIt.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(getIt()),
  );
  getIt.registerLazySingleton<LocalDataSource>(() => LocalDataSourceImpl());

  // Repository
  getIt.registerLazySingleton<RepositoryRepository>(
    () => RepositoryRepositoryImpl(
      remoteDataSource: getIt(),
      localDataSource: getIt(),
      networkInfo: getIt(),
    ),
  );

  // Use cases
  getIt.registerLazySingleton(() => FetchRepositories(getIt()));

  // BLoC
  getIt.registerFactory(() => RepoBloc(fetchRepositories: getIt()));
}
