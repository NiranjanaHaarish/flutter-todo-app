import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo_app/screens/signup_screen.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthController auth = Get.find();

  final RxBool loading = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Welcome Back 👋",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Login to continue managing your tasks",
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 40),

                /// EMAIL FIELD
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email),
                  ),
                ),

                const SizedBox(height: 16),

                /// PASSWORD FIELD
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                const SizedBox(height: 30),

                /// LOGIN BUTTON
                Obx(() => SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff4F46E5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: loading.value
                            ? null
                            : () async {
                                if (emailController.text.trim().isEmpty ||
                                    passwordController.text.trim().isEmpty) {
                                  Get.snackbar(
                                    "Error",
                                    "Please enter email and password",
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                  );
                                  return;
                                }

                                try {
                                  loading.value = true;

                                  await auth.login(
                                    emailController.text.trim(),
                                    passwordController.text.trim(),
                                  );
                                } on FirebaseAuthException catch (e) {
                                  String message = "Login failed";

                                  if (e.code == 'user-not-found') {
                                    message =
                                        "No account found with this email";
                                  } else if (e.code == 'wrong-password') {
                                    message = "Incorrect password";
                                  } else if (e.code == 'invalid-credential') {
                                    message = "Invalid email or password";
                                  } else if (e.code == 'invalid-email') {
                                    message = "Email format is incorrect";
                                  } else {
                                    message =
                                        e.message ?? "Authentication failed";
                                  }

                                  Get.snackbar(
                                    "Login Error",
                                    message,
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                  );
                                } catch (e) {
                                  Get.snackbar(
                                    "Error",
                                    "Something went wrong",
                                    snackPosition: SnackPosition.BOTTOM,
                                    backgroundColor: Colors.red,
                                    colorText: Colors.white,
                                  );
                                } finally {
                                  loading.value = false;
                                }
                              },
                        child: loading.value
                            ? const CircularProgressIndicator(
                                color: Colors.white)
                            : const Text(
                                "Login",
                              style: TextStyle(fontSize: 16,color: Colors.white),
                              ),
                      ),
                    )),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        Get.to(() => SignupScreen());
                      },
                      child: const Text("Sign Up"),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}