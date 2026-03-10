import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/task_model.dart';
import '../controllers/task_controller.dart';

class TaskTile extends StatelessWidget {

  final Task task;

  TaskTile({required this.task});

  final TaskController controller = Get.find();

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: Checkbox(
          value: task.completed,
          onChanged: (value) {
            controller.toggleComplete(task);
          }),

      title: Text(
        task.title,
        style: TextStyle(
            decoration: task.completed
                ? TextDecoration.lineThrough
                : null),
      ),

      trailing: IconButton(
          icon: Icon(Icons.delete),
          onPressed: () {
            controller.deleteTask(task.id);
          }),
    );
  }
}