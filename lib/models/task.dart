class Task {
  final String todo;
  final DateTime timestamp;
  bool done;

  Task({
    required this.todo,
    required this.timestamp,
    this.done = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'todo': todo,
      'timestamp': timestamp.toIso8601String(),
      'done': done,
    };
  }

  factory Task.fromMap(Map<dynamic, dynamic> task) {
    return Task(
      todo: task['todo']?.toString() ?? '',
      timestamp: task['timestamp'] != null
          ? (DateTime.tryParse(task['timestamp'].toString()) ?? DateTime.now())
          : DateTime.now(),
      done: task['done'] == true,
    );
  }
}
