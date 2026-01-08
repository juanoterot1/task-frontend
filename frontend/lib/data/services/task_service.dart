import 'dart:convert';

import '../../core/config/app_config.dart';
import '../../core/errors/app_exception.dart';
import '../../core/network/http_client.dart';
import '../models/task.dart';

class TaskService {
  TaskService({HttpClient? client}) : _client = client ?? HttpClient();

  final HttpClient _client;

  Future<PagedTasks> fetchTasks({
    required int page,
    required int limit,
    String sort = 'desc',
  }) async {
    final uri = Uri.parse('${AppConfig.baseUrl}/tasks')
        .replace(queryParameters: {
      'page': page.toString(),
      'limit': limit.toString(),
      'sort': sort,
    });

    final response = await _client.get(uri);
    if (response.statusCode >= 400) {
      throw AppException('No se pudo cargar tareas',
          statusCode: response.statusCode);
    }

    final body = jsonDecode(response.body);
    final items = _extractItems(body);
    return PagedTasks(
      items: items,
      hasMore: items.length == limit,
    );
  }

  Future<Task> createTask({
    required String title,
    String? description,
  }) async {
    final uri = Uri.parse('${AppConfig.baseUrl}/tasks');
    final response = await _client.post(uri, body: {
      'title': title,
      'description': description,
    });

    if (response.statusCode >= 400) {
      throw AppException('No se pudo crear la tarea',
          statusCode: response.statusCode);
    }

    final body = jsonDecode(response.body);
    final taskJson = body is Map ? Map<String, dynamic>.from(body) : <String, dynamic>{};
    return Task.fromJson(taskJson);
  }

  Future<Task> toggleComplete(String taskId) async {
    final uri = Uri.parse('${AppConfig.baseUrl}/tasks/$taskId/complete');
    final response = await _client.patch(uri);

    if (response.statusCode >= 400) {
      throw AppException('No se pudo actualizar la tarea',
          statusCode: response.statusCode);
    }

    final body = jsonDecode(response.body);
    final taskJson = body is Map ? Map<String, dynamic>.from(body) : <String, dynamic>{};
    return Task.fromJson(taskJson);
  }

  Future<void> deleteTask(String taskId) async {
    final uri = Uri.parse('${AppConfig.baseUrl}/tasks/$taskId');
    final response = await _client.delete(uri);

    if (response.statusCode >= 400) {
      throw AppException('No se pudo eliminar la tarea',
          statusCode: response.statusCode);
    }
  }

  List<Task> _extractItems(dynamic body) {
    if (body is List) {
      return body
          .whereType<Map<String, dynamic>>()
          .map(Task.fromJson)
          .toList();
    }

    if (body is Map<String, dynamic>) {
      final dynamic data = body['data'] ?? body['items'] ?? body['tasks'];
      if (data is List) {
        return data
            .whereType<Map<String, dynamic>>()
            .map(Task.fromJson)
            .toList();
      }
    }

    return [];
  }
}

class PagedTasks {
  PagedTasks({required this.items, required this.hasMore});

  final List<Task> items;
  final bool hasMore;
}
