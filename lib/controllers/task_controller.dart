import 'package:get/get.dart';
import '../models/task_model.dart';
import '../services/firebase_service.dart';
import 'auth_controller.dart';

class TaskController extends GetxController {

  final FirebaseService service = FirebaseService();
  final AuthController auth = Get.find();

  RxList<Task> tasks = <Task>[].obs;
  RxBool loading = false.obs;

  @override
  void onInit() {
    fetchTasks();
    super.onInit();
  }

  Future fetchTasks() async {

    final uid = auth.user.value!.uid;

    final data = await service.getTasks(uid);

    if (data == null) {
      tasks.clear();
      return;
    }

    List<Task> loadedTasks = [];

    data.forEach((id, value) {
      loadedTasks.add(Task.fromJson(id, value));
    });

    tasks.value = loadedTasks;
  }

  Future addTask(String title) async {

    final uid = auth.user.value!.uid;

    await service.addTask(uid, {
      "title": title,
      "completed": false
    });

    fetchTasks();
  }

  Future toggleComplete(Task task) async {

    final uid = auth.user.value!.uid;

    await service.updateTask(uid, task.id, {
      "completed": !task.completed
    });

    fetchTasks();
  }

  Future deleteTask(String id) async {

    final uid = auth.user.value!.uid;

    await service.deleteTask(uid, id);

    fetchTasks();
  }
 Future updateTask(String id, String title) async {

    final uid = auth.user.value!.uid;

    await service.updateTask(uid, id, {
      "title": title
    });

    fetchTasks();
  }

  
}