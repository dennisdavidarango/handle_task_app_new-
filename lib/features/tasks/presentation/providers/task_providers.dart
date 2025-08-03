import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/injection_container.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_filtered_tasks.dart';
import '../../domain/usecases/get_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/update_task.dart';

final getTasksUseCaseProvider = Provider((ref) => sl<GetTasks>());
final getTaskUseCaseProvider = Provider((ref) => sl<GetTask>());
final createTaskUseCaseProvider = Provider((ref) => sl<CreateTask>());
final updateTaskUseCaseProvider = Provider((ref) => sl<UpdateTask>());
final deleteTaskUseCaseProvider = Provider((ref) => sl<DeleteTask>());
final getFilteredTasksUseCaseProvider = Provider((ref) => sl<GetFilteredTasks>());

final tasksProvider = StateNotifierProvider<TasksNotifier, AsyncValue<List<Task>>>(
  (ref) => TasksNotifier(ref.read(getTasksUseCaseProvider)),
);

final filteredTasksProvider = StateNotifierProvider.family<FilteredTasksNotifier, AsyncValue<List<Task>>, bool>(
  (ref, completed) => FilteredTasksNotifier(ref.read(getFilteredTasksUseCaseProvider), completed),
);

final taskDetailProvider = StateNotifierProvider.family<TaskDetailNotifier, AsyncValue<Task?>, int>(
  (ref, id) => TaskDetailNotifier(ref.read(getTaskUseCaseProvider), id),
);

class TasksNotifier extends StateNotifier<AsyncValue<List<Task>>> {
  final GetTasks _getTasks;

  TasksNotifier(this._getTasks) : super(const AsyncValue.loading()) {
    loadTasks();
  }

  Future<void> loadTasks() async {
    state = const AsyncValue.loading();
    final result = await _getTasks();
    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (tasks) => state = AsyncValue.data(tasks),
    );
  }

  Future<void> refreshTasks() async {
    await loadTasks();
  }

  void updateTaskOptimistic(Task updatedTask) {
    state.whenData((tasks) {
      // Check if task already exists
      final existingIndex = tasks.indexWhere((task) => task.id == updatedTask.id);
      
      if (existingIndex != -1) {
        // Update existing task
        final updatedTasks = tasks.map((task) => 
          task.id == updatedTask.id ? updatedTask : task
        ).toList();
        state = AsyncValue.data(updatedTasks);
      } else {
        // Add new task at the beginning of the list
        final updatedTasks = [updatedTask, ...tasks];
        state = AsyncValue.data(updatedTasks);
      }
    });
  }
}

class FilteredTasksNotifier extends StateNotifier<AsyncValue<List<Task>>> {
  final GetFilteredTasks _getFilteredTasks;
  final bool _completed;

  FilteredTasksNotifier(this._getFilteredTasks, this._completed) : super(const AsyncValue.loading()) {
    loadFilteredTasks();
  }

  Future<void> loadFilteredTasks() async {
    state = const AsyncValue.loading();
    final result = await _getFilteredTasks(GetFilteredTasksParams(completed: _completed));
    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (tasks) => state = AsyncValue.data(tasks),
    );
  }
}

class TaskDetailNotifier extends StateNotifier<AsyncValue<Task?>> {
  final GetTask _getTask;
  final int _taskId;

  TaskDetailNotifier(this._getTask, this._taskId) : super(const AsyncValue.loading()) {
    loadTask();
  }

  Future<void> loadTask() async {
    state = const AsyncValue.loading();
    final result = await _getTask(GetTaskParams(id: _taskId));
    result.fold(
      (failure) => state = AsyncValue.error(failure, StackTrace.current),
      (task) => state = AsyncValue.data(task),
    );
  }

  void updateTaskOptimistic(Task updatedTask) {
    state = AsyncValue.data(updatedTask);
  }
}