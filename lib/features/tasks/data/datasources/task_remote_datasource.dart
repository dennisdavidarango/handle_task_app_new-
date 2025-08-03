import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/task_model.dart';

abstract class TaskRemoteDataSource {
  Future<List<TaskModel>> getTasks();
  Future<TaskModel> getTask(int id);
  Future<TaskModel> createTask(TaskModel task);
  Future<TaskModel> updateTask(TaskModel task);
  Future<void> deleteTask(int id);
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  final Dio dio;

  TaskRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<TaskModel>> getTasks() async {
    try {
      final response = await dio.get('${ApiConstants.jsonPlaceholderBaseUrl}/todos');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.take(20).map((json) => TaskModel(
          id: json['id'] as int,
          title: json['title'] as String,
          description: json['title'] as String, // JSONPlaceholder todos no tienen descripción separada
          completed: json['completed'] as bool,
          createdAt: DateTime.now().toIso8601String(),
        )).toList();
      } else {
        throw ServerException('Failed to load tasks');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Unknown error');
    }
  }

  @override
  Future<TaskModel> getTask(int id) async {
    try {
      final response = await dio.get('${ApiConstants.jsonPlaceholderBaseUrl}/todos/$id');
      if (response.statusCode == 200) {
        final json = response.data;
        return TaskModel(
          id: json['id'] as int,
          title: json['title'] as String,
          description: json['title'] as String, // JSONPlaceholder todos no tienen descripción separada
          completed: json['completed'] as bool,
          createdAt: DateTime.now().toIso8601String(),
        );
      } else {
        throw ServerException('Failed to load task');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Unknown error');
    }
  }

  @override
  Future<TaskModel> createTask(TaskModel task) async {
    try {
      final response = await dio.post(
        '${ApiConstants.jsonPlaceholderBaseUrl}/todos',
        data: {
          'title': task.title,
          'completed': task.completed,
        },
      );
      if (response.statusCode == 201) {
        final json = response.data;
        return TaskModel(
          id: json['id'] as int,
          title: json['title'] as String,
          description: task.description,
          completed: json['completed'] as bool? ?? false,
          createdAt: DateTime.now().toIso8601String(),
        );
      } else {
        throw ServerException('Failed to create task');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Unknown error');
    }
  }

  @override
  Future<TaskModel> updateTask(TaskModel task) async {
    try {
      final response = await dio.put(
        '${ApiConstants.jsonPlaceholderBaseUrl}/todos/${task.id}',
        data: {
          'title': task.title,
          'completed': task.completed,
        },
      );
      if (response.statusCode == 200) {
        final json = response.data;
        return TaskModel(
          id: json['id'] as int,
          title: json['title'] as String,
          description: task.description,
          completed: json['completed'] as bool,
          createdAt: task.createdAt,
          updatedAt: DateTime.now().toIso8601String(),
        );
      } else {
        throw ServerException('Failed to update task');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Unknown error');
    }
  }

  @override
  Future<void> deleteTask(int id) async {
    try {
      final response = await dio.delete('${ApiConstants.jsonPlaceholderBaseUrl}/todos/$id');
      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerException('Failed to delete task');
      }
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Unknown error');
    }
  }
}