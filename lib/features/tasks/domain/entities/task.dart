import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';

@freezed
class Task with _$Task {
  const factory Task({
    required int id,
    required String title,
    required String description,
    required bool completed,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Task;
}