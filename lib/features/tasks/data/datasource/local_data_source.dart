import 'package:hive_flutter/hive_flutter.dart';
import 'package:tasks_app/features/tasks/domain/entities/task.dart';

import '../models/task_model.dart';

class TaskLocalDataSource {
  TaskLocalDataSource(this._box);

  final Box _box;

  List<Map<String, dynamic>> readAll() {
    return _box.values
        // Schema and theme values share this box; task records are maps.
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  Future<void> write(TaskEntity task) async {
    final map = TaskModel.fromEntity(task).toMap();
    await _box.put(task.id, map);
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }
}
