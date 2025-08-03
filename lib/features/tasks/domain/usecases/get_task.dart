import 'package:dartz/dartz.dart' hide Task;
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetTask {
  final TaskRepository repository;

  GetTask(this.repository);

  Future<Either<Failure, Task>> call(GetTaskParams params) async {
    return await repository.getTask(params.id);
  }
}

class GetTaskParams extends Equatable {
  final int id;

  const GetTaskParams({required this.id});

  @override
  List<Object> get props => [id];
}