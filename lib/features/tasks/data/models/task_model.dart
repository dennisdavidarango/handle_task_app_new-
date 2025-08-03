import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/task.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    required int id,
    required String title,
    @Default('') String description,
    required bool completed,
    @Default('') String createdAt,
    @Default(null) String? updatedAt,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) => _$TaskModelFromJson(json);

  const TaskModel._();

  Task toEntity() => Task(
    id: id,
    title: title,
    description: description,
    completed: completed,
    createdAt: DateTime.parse(createdAt),
    updatedAt: updatedAt != null ? DateTime.parse(updatedAt!) : null,
  );

  factory TaskModel.fromEntity(Task task) => TaskModel(
    id: task.id,
    title: task.title,
    description: task.description,
    completed: task.completed,
    createdAt: task.createdAt.toIso8601String(),
    updatedAt: task.updatedAt?.toIso8601String(),
  );

  Map<String, dynamic> toDatabaseJson() => {
    'id': id,
    'title': title,
    'description': description,
    'completed': completed ? 1 : 0,
    'createdAt': createdAt,
    'updatedAt': updatedAt,
  };

  factory TaskModel.fromDatabaseJson(Map<String, dynamic> json) => TaskModel(
    id: json['id'] as int,
    title: json['title'] as String,
    description: json['description'] as String,
    completed: (json['completed'] as int) == 1,
    createdAt: json['createdAt'] as String,
    updatedAt: json['updatedAt'] as String?,
  );
}