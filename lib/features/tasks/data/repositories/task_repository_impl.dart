import 'package:dartz/dartz.dart' hide Task;
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_local_datasource.dart';
import '../datasources/task_remote_datasource.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;
  final TaskLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  TaskRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Task>>> getTasks() async {
    if (await networkInfo.isConnected) {
      try {
        final remoteTasks = await remoteDataSource.getTasks();
        try {
          await localDataSource.cacheTasks(remoteTasks);
        } on CacheException {
          // Ignore cache errors, continue with remote data
        }
        return Right(remoteTasks.map((model) => model.toEntity()).toList());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      try {
        final localTasks = await localDataSource.getCachedTasks();
        return Right(localTasks.map((model) => model.toEntity()).toList());
      } on CacheException {
        return Left(CacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, Task>> getTask(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteTask = await remoteDataSource.getTask(id);
        try {
          await localDataSource.cacheTask(remoteTask);
        } on CacheException {
          // Ignore cache errors, continue with remote data
        }
        return Right(remoteTask.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      try {
        final localTask = await localDataSource.getCachedTask(id);
        return Right(localTask.toEntity());
      } on CacheException {
        return Left(CacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, Task>> createTask(Task task) async {
    if (await networkInfo.isConnected) {
      try {
        final taskModel = TaskModel.fromEntity(task);
        final createdTask = await remoteDataSource.createTask(taskModel);
        try {
          await localDataSource.cacheTask(createdTask);
        } on CacheException {
          // Ignore cache errors, continue with remote data
        }
        return Right(createdTask.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      try {
        final taskModel = TaskModel.fromEntity(task);
        await localDataSource.cacheTask(taskModel);
        return Right(task);
      } on CacheException {
        return Left(CacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, Task>> updateTask(Task task) async {
    if (await networkInfo.isConnected) {
      try {
        final taskModel = TaskModel.fromEntity(task);
        final updatedTask = await remoteDataSource.updateTask(taskModel);
        try {
          await localDataSource.cacheTask(updatedTask);
        } on CacheException {
          // Ignore cache errors, continue with remote data
        }
        return Right(updatedTask.toEntity());
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      try {
        final taskModel = TaskModel.fromEntity(task);
        await localDataSource.cacheTask(taskModel);
        return Right(task);
      } on CacheException {
        return Left(CacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteTask(int id) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteTask(id);
        await localDataSource.deleteTask(id);
        return Right(unit);
      } on ServerException catch (e) {
        return Left(ServerFailure(e.message));
      }
    } else {
      try {
        await localDataSource.deleteTask(id);
        return Right(unit);
      } on CacheException {
        return Left(CacheFailure());
      }
    }
  }

  @override
  Future<Either<Failure, List<Task>>> getFilteredTasks(bool completed) async {
    final tasksResult = await getTasks();
    return tasksResult.fold(
      (failure) => Left(failure),
      (tasks) => Right(tasks.where((task) => task.completed == completed).toList()),
    );
  }
}