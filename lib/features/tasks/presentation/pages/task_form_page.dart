import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/create_task.dart';
import '../../domain/usecases/update_task.dart';
import '../providers/task_providers.dart';

class TaskFormPage extends ConsumerStatefulWidget {
  final int? taskId;
  final bool isEdit;

  const TaskFormPage({
    super.key,
    this.taskId,
    this.isEdit = false,
  });

  @override
  ConsumerState<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends ConsumerState<TaskFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _isLoading = false;
  Task? _originalTask;

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.taskId != null) {
      _loadTask();
    }
  }

  void _loadTask() async {
    if (widget.taskId == null) return;
    
    final taskAsync = ref.read(taskDetailProvider(widget.taskId!));
    taskAsync.whenData((task) {
      if (task != null) {
        setState(() {
          _originalTask = task;
          _titleController.text = task.title;
          _descriptionController.text = task.description;
        });
      }
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            _buildModernAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildModernSectionTitle('Información de la Tarea'),
                      const SizedBox(height: 24),
                      _buildModernTitleField(),
                      const SizedBox(height: 24),
                      _buildModernDescriptionField(),
                      const SizedBox(height: 40),
                      _buildModernSaveButton(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        children: [
          FilledButton.tonalIcon(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_rounded, size: 20),
            label: const Text('Atrás'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                widget.isEdit ? 'Editar Tarea' : 'Crear Tarea',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).colorScheme.onSurface,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
          FilledButton.icon(
            onPressed: _isLoading ? null : _saveTask,
            icon: _isLoading 
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(widget.isEdit ? Icons.update_rounded : Icons.add_task_rounded),
            label: Text(widget.isEdit ? 'Actualizar' : 'Crear'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModernSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w800,
        color: Theme.of(context).colorScheme.onSurface,
        letterSpacing: -0.3,
      ),
    );
  }

  Widget _buildModernTitleField() {
    return TextFormField(
      controller: _titleController,
      decoration: InputDecoration(
        labelText: 'Título de la tarea',
        hintText: 'Escribe un título descriptivo...',
        prefixIcon: Icon(
          Icons.title_rounded,
          color: Theme.of(context).colorScheme.primary,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        contentPadding: const EdgeInsets.all(20),
        labelStyle: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'El título es requerido';
        }
        return null;
      },
      maxLength: 100,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildModernDescriptionField() {
    return TextFormField(
      controller: _descriptionController,
      decoration: InputDecoration(
        labelText: 'Descripción',
        hintText: 'Describe los detalles de tu tarea...',
        prefixIcon: Padding(
          padding: const EdgeInsets.only(bottom: 80), // Align with top of text
          child: Icon(
            Icons.description_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outline,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        contentPadding: const EdgeInsets.all(20),
        labelStyle: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
        alignLabelWithHint: true,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'La descripción es requerida';
        }
        return null;
      },
      maxLines: 6,
      maxLength: 500,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        height: 1.4,
      ),
    );
  }

  Widget _buildModernSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: _isLoading ? null : _saveTask,
        icon: _isLoading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Icon(
                widget.isEdit ? Icons.update_rounded : Icons.add_task_rounded,
                size: 24,
              ),
        label: Text(
          widget.isEdit ? 'Actualizar Tarea' : 'Crear Tarea',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.1,
          ),
        ),
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: _isLoading ? 0 : 4,
          shadowColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
        ),
      ),
    );
  }

  void _saveTask() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      if (widget.isEdit && _originalTask != null) {
        await _updateTask();
      } else {
        await _createTask();
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _createTask() async {
    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      completed: false,
      createdAt: DateTime.now(),
    );

    final createUseCase = ref.read(createTaskUseCaseProvider);
    final result = await createUseCase(CreateTaskParams(task: task));

    result.fold(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al crear la tarea: $failure'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      (createdTask) {
        // Add task optimistically to the list
        ref.read(tasksProvider.notifier).updateTaskOptimistic(createdTask);
        
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.white),
                const SizedBox(width: 8),
                const Text('¡Tarea creada exitosamente!'),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
            action: SnackBarAction(
              label: 'Ver tarea',
              textColor: Colors.white,
              onPressed: () {
                context.pushReplacement('/task/${createdTask.id}');
              },
            ),
          ),
        );
        
        // Refresh tasks list in background to sync with backend
        ref.read(tasksProvider.notifier).refreshTasks();
        
        // Navigate back to tasks list
        context.pop();
      },
    );
  }

  Future<void> _updateTask() async {
    if (_originalTask == null) return;

    final updatedTask = _originalTask!.copyWith(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      updatedAt: DateTime.now(),
    );

    final updateUseCase = ref.read(updateTaskUseCaseProvider);
    final result = await updateUseCase(UpdateTaskParams(task: updatedTask));

    result.fold(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al actualizar la tarea: $failure'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      (task) {
        // Refresh data
        ref.read(tasksProvider.notifier).refreshTasks();
        if (widget.taskId != null) {
          ref.read(taskDetailProvider(widget.taskId!).notifier).loadTask();
        }
        
        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 8),
                const Text('¡Tarea actualizada exitosamente!'),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        
        context.pop();
      },
    );
  }
}