import 'package:dartz/dartz.dart' hide Task;
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:handle_task_app_new/core/error/failures.dart';
import 'package:handle_task_app_new/features/tasks/domain/entities/task.dart';
import 'package:handle_task_app_new/features/tasks/domain/repositories/task_repository.dart';
import 'package:handle_task_app_new/features/tasks/domain/usecases/get_tasks.dart';

import 'get_tasks_test.mocks.dart';

@GenerateMocks([TaskRepository])
void main() {
  late GetTasks usecase;
  late MockTaskRepository mockTaskRepository;

  setUp(() {
    mockTaskRepository = MockTaskRepository();
    usecase = GetTasks(mockTaskRepository);
  });

  final tTaskList = [
    Task(
      id: 1,
      title: 'Test Task 1',
      description: 'Test Description 1',
      completed: false,
      createdAt: DateTime.now(),
    ),
    Task(
      id: 2,
      title: 'Test Task 2',
      description: 'Test Description 2',
      completed: true,
      createdAt: DateTime.now(),
    ),
  ];

  test('should get list of tasks from the repository', () async {
    when(mockTaskRepository.getTasks())
        .thenAnswer((_) async => Right(tTaskList));

    final result = await usecase();

    expect(result, Right(tTaskList));
    verify(mockTaskRepository.getTasks());
    verifyNoMoreInteractions(mockTaskRepository);
  });

  test('should return server failure when repository fails', () async {
    const tFailure = ServerFailure('Server error');
    when(mockTaskRepository.getTasks())
        .thenAnswer((_) async => const Left(tFailure));

    final result = await usecase();

    expect(result, const Left(tFailure));
    verify(mockTaskRepository.getTasks());
    verifyNoMoreInteractions(mockTaskRepository);
  });
}