import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/errors/app_exception.dart';
import '../data/models/task.dart';
import '../data/repositories/task_repository.dart';
import '../data/services/task_service.dart';
import 'task_state.dart';

class TaskNotifier extends StateNotifier<TaskState> {
  TaskNotifier(this._repository) : super(const TaskState());

  final TaskRepository _repository;

  static const int _limit = 10;
  static const String _sort = 'desc';

  Future<void> loadInitial() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, errorMessage: null, page: 1);
    await _loadPage(1, replace: true);
  }

  Future<void> refresh() async {
    if (state.isRefreshing) return;
    state = state.copyWith(isRefreshing: true, errorMessage: null, page: 1);
    await _loadPage(1, replace: true, isRefresh: true);
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingMore || state.isLoading) return;
    state = state.copyWith(isLoadingMore: true, errorMessage: null);
    await _loadPage(state.page + 1, replace: false);
  }

  Future<void> createTask({
    required String title,
    String? description,
  }) async {
    try {
      await _repository.createTask(title: title, description: description);
      await refresh();
    } on AppException catch (e) {
      state = state.copyWith(errorMessage: e.message);
      rethrow;
    } catch (_) {
      state = state.copyWith(errorMessage: 'Error inesperado al crear');
      rethrow;
    }
  }

  Future<void> toggleComplete(Task task) async {
    final currentTasks = [...state.tasks];
    final index = currentTasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;

    currentTasks[index] = task.copyWith(completed: !task.completed);
    state = state.copyWith(tasks: currentTasks, errorMessage: null);

    try {
      final updated = await _repository.toggleComplete(task.id);
      final updatedTasks = [...state.tasks];
      final updateIndex = updatedTasks.indexWhere((t) => t.id == task.id);
      if (updateIndex != -1) {
        updatedTasks[updateIndex] = updated;
        state = state.copyWith(tasks: updatedTasks);
      }
    } on AppException catch (e) {
      state = state.copyWith(errorMessage: e.message);
      state = state.copyWith(tasks: _rollbackTask(task));
      rethrow;
    } catch (_) {
      state = state.copyWith(errorMessage: 'Error inesperado al actualizar');
      state = state.copyWith(tasks: _rollbackTask(task));
      rethrow;
    }
  }

  Future<void> deleteTask(Task task) async {
    final currentTasks = [...state.tasks];
    state = state.copyWith(
      tasks: currentTasks.where((t) => t.id != task.id).toList(),
      errorMessage: null,
    );

    try {
      await _repository.deleteTask(task.id);
    } on AppException catch (e) {
      state = state.copyWith(errorMessage: e.message, tasks: currentTasks);
      rethrow;
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Error inesperado al eliminar',
        tasks: currentTasks,
      );
      rethrow;
    }
  }

  Future<void> _loadPage(int page, {required bool replace, bool isRefresh = false}) async {
    try {
      final response = await _repository.fetchTasks(
        page: page,
        limit: _limit,
        sort: _sort,
      );
      final tasks = replace
          ? response.items
          : [...state.tasks, ...response.items];
      state = state.copyWith(
        tasks: tasks,
        isLoading: false,
        isRefreshing: false,
        isLoadingMore: false,
        errorMessage: null,
        page: page,
        hasMore: response.hasMore,
      );
    } on AppException catch (e) {
      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        isLoadingMore: false,
        errorMessage: e.message,
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        isLoadingMore: false,
        errorMessage: 'Error inesperado al cargar tareas',
      );
    }
  }

  List<Task> _rollbackTask(Task task) {
    final tasks = [...state.tasks];
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
    }
    return tasks;
  }
}

final taskNotifierProvider = StateNotifierProvider<TaskNotifier, TaskState>((ref) {
  return TaskNotifier(TaskRepository(service: TaskService()));
});
