import 'package:flutter_test/flutter_test.dart';
import 'package:todo_hive_app/models/task.dart';

void main() {
  group('Task Model Tests', () {
    test('toMap and fromMap work correctly with valid data', () {
      final now = DateTime.now();
      final task = Task(todo: 'Test Hive Task', timestamp: now, done: false);

      final map = task.toMap();
      expect(map['todo'], 'Test Hive Task');
      expect(map['done'], false);
      expect(map['timestamp'], now.toIso8601String());

      final restored = Task.fromMap(map);
      expect(restored.todo, 'Test Hive Task');
      expect(restored.done, false);
      expect(restored.timestamp.toIso8601String(), now.toIso8601String());
    });

    test('fromMap handles missing or null fields gracefully', () {
      final restored = Task.fromMap({});
      expect(restored.todo, '');
      expect(restored.done, false);
      expect(restored.timestamp, isA<DateTime>());
    });
  });
}
