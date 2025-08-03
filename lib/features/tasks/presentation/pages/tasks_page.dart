import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/usecases/update_task.dart';
import '../providers/task_providers.dart';
import '../widgets/task_list_item.dart';

enum TaskFilter { all, completed, pending }

class TasksPage extends ConsumerStatefulWidget {
  const TasksPage({super.key});

  @override
  ConsumerState<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends ConsumerState<TasksPage> {
  TaskFilter _currentFilter = TaskFilter.all;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            _buildModernHeader(context),
            _buildFilterChips(),
            Expanded(child: _buildTasksList()),
          ],
        ),
      ),
    );
  }

  Widget _buildModernHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mis Tareas',
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: Theme.of(context).colorScheme.onSurface,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Organiza tu día de manera eficiente',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: () => context.push('/countries'),
                icon: const Icon(Icons.public, size: 20),
                label: const Text('Países'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildCreateTaskButton(context),
        ],
      ),
    );
  }

  Widget _buildCreateTaskButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: () => context.push('/task/create'),
        icon: const Icon(Icons.add_task, size: 24),
        label: const Text(
          'Crear Nueva Tarea',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.1,
          ),
        ),
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 2,
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildModernFilterChip('Todas', TaskFilter.all, Icons.list),
                  const SizedBox(width: 12),
                  _buildModernFilterChip('Completadas', TaskFilter.completed, Icons.check_circle),
                  const SizedBox(width: 12),
                  _buildModernFilterChip('Pendientes', TaskFilter.pending, Icons.pending),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernFilterChip(String label, TaskFilter filter, IconData icon) {
    final isSelected = _currentFilter == filter;
    return FilterChip(
      selected: isSelected,
      onSelected: (selected) => setState(() => _currentFilter = filter),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: isSelected 
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: isSelected 
                  ? Theme.of(context).colorScheme.onPrimary
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      selectedColor: Theme.of(context).colorScheme.primary,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      side: BorderSide.none,
      elevation: isSelected ? 2 : 0,
      shadowColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.4),
    );
  }

  Widget _buildTasksList() {
    switch (_currentFilter) {
      case TaskFilter.all:
        return _buildAllTasks();
      case TaskFilter.completed:
        return _buildFilteredTasks(true);
      case TaskFilter.pending:
        return _buildFilteredTasks(false);
    }
  }

  Widget _buildAllTasks() {
    final tasksAsync = ref.watch(tasksProvider);
    return tasksAsync.when(
      data: (tasks) {
        if (tasks.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.read(tasksProvider.notifier).refreshTasks();
            },
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 80),
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(70),
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.assignment_rounded,
                          size: 72,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        '¡Comienza tu día productivo!',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: Theme.of(context).colorScheme.onSurface,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Crea tu primera tarea y mantén todo\norganizado en un solo lugar',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 32),
                      FilledButton.icon(
                        onPressed: () => context.push('/task/create'),
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Crear mi primera tarea'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () async {
            ref.read(tasksProvider.notifier).refreshTasks();
          },
          child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return TaskListItem(
                task: task,
                onTap: () => context.push('/task/${task.id}'),
                onToggleComplete: () => _toggleTaskComplete(task),
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            SizedBox(height: 16),
            Text('Error: $error'),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(tasksProvider.notifier).refreshTasks(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilteredTasks(bool completed) {
    final tasksAsync = ref.watch(filteredTasksProvider(completed));
    return tasksAsync.when(
      data: (tasks) {
        if (tasks.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.read(filteredTasksProvider(completed).notifier).loadFilteredTasks();
            },
            child: ListView(
              children: [
                const SizedBox(height: 100),
                Center(
                  child: Column(
                    children: [
                      Icon(
                        completed ? Icons.task_alt : Icons.pending_actions,
                        size: 64,
                        color: Colors.grey,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        completed ? 'No hay tareas completadas' : 'No hay tareas pendientes',
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        completed ? 'Completa algunas tareas para verlas aquí' : 'Crea nuevas tareas o marca algunas como pendientes',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () async {
            ref.read(filteredTasksProvider(completed).notifier).loadFilteredTasks();
          },
          child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return TaskListItem(
                task: task,
                onTap: () => context.push('/task/${task.id}'),
                onToggleComplete: () => _toggleTaskComplete(task),
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text('Error: $error'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.read(filteredTasksProvider(completed).notifier).loadFilteredTasks(),
              child: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleTaskComplete(task) async {
    final updatedTask = task.copyWith(
      completed: !task.completed,
      updatedAt: DateTime.now(),
    );
    
    // Update UI immediately (optimistic update)
    ref.read(tasksProvider.notifier).updateTaskOptimistic(updatedTask);
    
    // Show immediate feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              updatedTask.completed ? Icons.check_circle : Icons.radio_button_unchecked,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            Text(updatedTask.completed ? 'Tarea marcada como completada' : 'Tarea marcada como pendiente'),
          ],
        ),
        backgroundColor: updatedTask.completed ? Colors.green : Colors.orange,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
    
    // Update backend
    final updateUseCase = ref.read(updateTaskUseCaseProvider);
    final result = await updateUseCase(UpdateTaskParams(task: updatedTask));
    
    result.fold(
      (failure) {
        // Revert optimistic update on failure
        ref.read(tasksProvider.notifier).updateTaskOptimistic(task);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al actualizar la tarea: $failure'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      (_) {
        // Refresh filtered tasks if needed
        if (_currentFilter != TaskFilter.all) {
          ref.read(filteredTasksProvider(_currentFilter == TaskFilter.completed).notifier).loadFilteredTasks();
        }
      },
    );
  }
}