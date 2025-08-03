import 'package:dartz/dartz.dart' hide Task;
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetFilteredTasks {
  final TaskRepository repository;

  GetFilteredTasks(this.repository);

  Future<Either<Failure, List<Task>>> call(GetFilteredTasksParams params) async {
    return await repository.getFilteredTasks(params.completed);
  }
}

class GetFilteredTasksParams extends Equatable {
  final bool completed;

  const GetFilteredTasksParams({required this.completed});

  @override
  List<Object> get props => [completed];
}