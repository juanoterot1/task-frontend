import '../models/task.dart';
import '../services/task_service.dart';

class TaskRepository {
  TaskRepository({TaskService? service}) : _service = service ?? TaskService();

  final TaskService _service;

  Future<PagedTasks> fetchTasks({
    required int page,
    required int limit,
    String sort = 'desc',
  }) {
    return _service.fetchTasks(page: page, limit: limit, sort: sort);
  }

  Future<Task> createTask({
    required String title,
    String? description,
  }) {
    return _service.createTask(title: title, description: description);
  }

  Future<Task> toggleComplete(String taskId) {
    return _service.toggleComplete(taskId);
  }

  Future<void> deleteTask(String taskId) {
    return _service.deleteTask(taskId);
  }
}
