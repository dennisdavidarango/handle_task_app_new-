import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/foundation.dart' show kIsWeb, kDebugMode;

import '../constants/api_constants.dart';

import '../database/database_helper.dart';
import '../network/network_info.dart';
import '../../features/tasks/data/datasources/task_local_datasource.dart';
import '../../features/tasks/data/datasources/task_remote_datasource.dart';
import '../../features/tasks/data/repositories/task_repository_impl.dart';
import '../../features/tasks/domain/repositories/task_repository.dart';
import '../../features/tasks/domain/usecases/create_task.dart';
import '../../features/tasks/domain/usecases/delete_task.dart';
import '../../features/tasks/domain/usecases/get_filtered_tasks.dart';
import '../../features/tasks/domain/usecases/get_task.dart';
import '../../features/tasks/domain/usecases/get_tasks.dart';
import '../../features/tasks/domain/usecases/update_task.dart';
import '../../features/countries/data/datasources/country_remote_datasource.dart';
import '../../features/countries/data/repositories/country_repository_impl.dart';
import '../../features/countries/domain/repositories/country_repository.dart';
import '../../features/countries/domain/usecases/get_countries.dart';

final sl = GetIt.instance;

Future<void> init() async {
  await initFeatures();
  await initCore();
  await initExternal();
}

Future<void> initFeatures() async {
  sl.registerLazySingleton(() => GetTasks(sl()));
  sl.registerLazySingleton(() => GetTask(sl()));
  sl.registerLazySingleton(() => CreateTask(sl()));
  sl.registerLazySingleton(() => UpdateTask(sl()));
  sl.registerLazySingleton(() => DeleteTask(sl()));
  sl.registerLazySingleton(() => GetFilteredTasks(sl()));
  sl.registerLazySingleton(() => GetCountries(sl()));

  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<CountryRepository>(
    () => CountryRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<TaskRemoteDataSource>(
    () => TaskRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(database: kIsWeb ? null : sl<Database>()),
  );

  sl.registerLazySingleton<CountryRemoteDataSource>(
    () => CountryRemoteDataSourceImpl(client: sl()),
  );
}

Future<void> initCore() async {
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
}

Future<void> initExternal() async {
  // Solo inicializar base de datos si no estamos en web
  if (!kIsWeb) {
    try {
      final database = await DatabaseHelper().database;
      sl.registerLazySingleton<Database>(() => database);
    } catch (e) {
      // En caso de error, registrar null para que el datasource local maneje el error
      if (kDebugMode) print('Database initialization failed: $e');
    }
  }

  final dio = Dio();
  dio.options.connectTimeout = Duration(milliseconds: ApiConstants.connectTimeout);
  dio.options.receiveTimeout = Duration(milliseconds: ApiConstants.receiveTimeout);
  sl.registerLazySingleton(() => dio);

  final HttpLink httpLink = HttpLink(ApiConstants.countriesGraphQLUrl);
  sl.registerLazySingleton(() => GraphQLClient(
    link: httpLink,
    cache: GraphQLCache(store: InMemoryStore()),
  ));
}