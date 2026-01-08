import 'package:flutter_test/flutter_test.dart';

import 'package:todo_frontend/data/models/task.dart';

void main() {
  test('Task.fromJson supports id and _id plus completed fields', () {
    final task = Task.fromJson({
      '_id': 'abc123',
      'title': 'Test',
      'description': 'Desc',
      'isCompleted': true,
      'createdAt': '2024-01-01T00:00:00.000Z',
    });

    expect(task.id, 'abc123');
    expect(task.title, 'Test');
    expect(task.description, 'Desc');
    expect(task.completed, true);
    expect(task.createdAt, isNotNull);
  });
}
