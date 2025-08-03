import 'package:go_router/go_router.dart';
import '../../features/countries/presentation/pages/countries_page.dart';
import '../../features/tasks/presentation/pages/task_detail_page.dart';
import '../../features/tasks/presentation/pages/task_form_page.dart';
import '../../features/tasks/presentation/pages/tasks_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const TasksPage(),
    ),
    GoRoute(
      path: '/task/create',
      builder: (context, state) => const TaskFormPage(),
    ),
    GoRoute(
      path: '/task/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return TaskDetailPage(taskId: id);
      },
    ),
    GoRoute(
      path: '/task/:id/edit',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return TaskFormPage(taskId: id, isEdit: true);
      },
    ),
    GoRoute(
      path: '/countries',
      builder: (context, state) => const CountriesPage(),
    ),
  ],
);