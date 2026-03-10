import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/task_controller.dart';
import '../controllers/auth_controller.dart';
import '../models/task_model.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final TaskController taskController = Get.put(TaskController());
  final AuthController authController = Get.find();

  final TextEditingController taskTextController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:  const Text(
    "Your Task List",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),
  backgroundColor: const Color(0xff4F46E5),
  centerTitle: false,
  iconTheme: const IconThemeData(
    color: Colors.white,
  ),

        actions: [

          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authController.logout();
            },
          )

        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// USER GREETING
            Obx(() => Text(
                  "Hello ${authController.user.value?.displayName ?? 'User'}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                )),

            const SizedBox(height: 20),

            /// TASK LIST
            Expanded(
              child: Obx(() {

                if (taskController.loading.value) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (taskController.tasks.isEmpty) {

                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: const [

                        Icon(
                          Icons.task_alt,
                          size: 80,
                          color: Colors.grey,
                        ),

                        SizedBox(height: 10),

                        Text(
                          "No tasks yet",
                          style: TextStyle(fontSize: 18),
                        ),

                      ],
                    ),
                  );
                }

                return ListView.builder(

                  itemCount: taskController.tasks.length,

                  itemBuilder: (context, index) {

                    final Task task = taskController.tasks[index];

                    return Card(

                      margin: const EdgeInsets.only(bottom: 12),

                      elevation: 3,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: ListTile(

                        leading: Checkbox(
                          value: task.completed,
                          onChanged: (_) {
                            taskController.toggleComplete(task);
                          },
                        ),

                        title: Text(
                          task.title,
                          style: TextStyle(
                            fontSize: 16,
                            decoration: task.completed
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,

                          children: [

                            /// EDIT BUTTON
                            IconButton(
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.blue,
                              ),

                              onPressed: () {
                                showTaskBottomSheet(task:task);
                              },
                            ),

                            /// DELETE BUTTON
                            IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),

                              onPressed: () {
                                taskController.deleteTask(task.id);
                              },
                            ),

                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            )

          ],
        ),
      ),

      /// ADD TASK BUTTON
      floatingActionButton: FloatingActionButton.extended(

        backgroundColor: const Color(0xff4F46E5),

        onPressed: () {
          showTaskBottomSheet();
        },

        icon: const Icon(Icons.add,color: Colors.white,),

        label: const Text(
          "Add Task",
          style: TextStyle(
      fontWeight: FontWeight.bold,
      color: Colors.white,
          )
        ),
      ),
    );
  }

void showTaskBottomSheet({Task? task}) {

  if (task != null) {
    taskTextController.text = task.title;
  } else {
    taskTextController.clear();
  }

  Get.bottomSheet(

    Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Text(
            task == null ? "Add Task" : "Edit Task",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: taskTextController,
            decoration: InputDecoration(
              hintText: "Enter task title",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff4F46E5),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),

              onPressed: () {

                if (taskTextController.text.trim().isEmpty) {

                  Get.snackbar(
                    "Error",
                    "Task cannot be empty",
                    snackPosition: SnackPosition.BOTTOM,
                  );

                  return;
                }

                if (task == null) {

                  taskController.addTask(
                    taskTextController.text.trim(),
                  );

                } else {

                  taskController.updateTask(
                    task.id,
                    taskTextController.text.trim(),
                  );

                }

                Get.back();
              },

              child: Text(task == null ? "Add Task" : "Update Task",
              style: TextStyle(
      fontWeight: FontWeight.bold,
      color: Colors.white,
              )
              ),
            ),
          ),

          const SizedBox(height: 10),

        ],
      ),
    ),
  );
}
}