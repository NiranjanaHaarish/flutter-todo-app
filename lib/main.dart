import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todo_app/controllers/auth_controller.dart';
import 'package:todo_app/screens/home_screen.dart';
import 'package:todo_app/screens/login_screen.dart';

Future<void> main() async {
    WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  Get.put(AuthController());

  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  final AuthController authController = Get.find();

   MyApp({super.key});

   @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
  debugShowCheckedModeBanner: false,
  title: "Task Manager",

  theme: ThemeData(
    primaryColor: const Color(0xff4F46E5),
    scaffoldBackgroundColor: Colors.grey.shade100,

    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Color(0xff4F46E5),
      centerTitle: true,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  ),

  home: Obx(() =>
      authController.user.value == null
          ? LoginScreen()
          : HomeScreen()),
);
  }
}