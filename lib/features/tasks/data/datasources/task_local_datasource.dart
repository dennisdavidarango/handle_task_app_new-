import 'package:sqflite/sqflite.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../../../core/error/exceptions.dart';
import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getCachedTasks();
  Future<TaskModel> getCachedTask(int id);
  Future<void> cacheTask(TaskModel taskModel);
  Future<void> cacheTasks(List<TaskModel> tasks);
  Future<void> deleteTask(int id);
  Future<void> clearCache();
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final Database? database;

  TaskLocalDataSourceImpl({required this.database});

  @override
  Future<List<TaskModel>> getCachedTasks() async {
    if (kIsWeb || database == null) {
      throw CacheException();
    }
    try {
      final maps = await database!.query('tasks');
      return maps.map((map) => TaskModel.fromDatabaseJson(map)).toList();
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<TaskModel> getCachedTask(int id) async {
    if (kIsWeb || database == null) {
      throw CacheException();
    }
    try {
      final maps = await database!.query(
        'tasks',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isNotEmpty) {
        return TaskModel.fromDatabaseJson(maps.first);
      } else {
        throw CacheException();
      }
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> cacheTask(TaskModel taskModel) async {
    if (kIsWeb || database == null) {
      return; // Silently fail on web
    }
    try {
      await database!.insert(
        'tasks',
        taskModel.toDatabaseJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    if (kIsWeb || database == null) {
      return; // Silently fail on web
    }
    try {
      final batch = database!.batch();
      for (final task in tasks) {
        batch.insert(
          'tasks',
          task.toDatabaseJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
      await batch.commit();
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> deleteTask(int id) async {
    if (kIsWeb || database == null) {
      return; // Silently fail on web
    }
    try {
      await database!.delete(
        'tasks',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> clearCache() async {
    if (kIsWeb || database == null) {
      return; // Silently fail on web
    }
    try {
      await database!.delete('tasks');
    } catch (e) {
      throw CacheException();
    }
  }
}