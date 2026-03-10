import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../controllers/auth_controller.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final AuthController auth = Get.find();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final RxBool loading = false.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  const Text(
    "Create your Account",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),
  backgroundColor: const Color(0xff4F46E5),
  centerTitle: false,
  iconTheme: const IconThemeData(
    color: Colors.white,
  ),),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "Sign Up 🚀",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                Text(
                  "Create an account to manage your tasks",
                  style: TextStyle(color: Colors.grey.shade600),
                ),

                const SizedBox(height: 40),

                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Name",
                    prefixIcon: Icon(Icons.person),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 16),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Confirm Password",
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ),

                const SizedBox(height: 30),

                Obx(
                  () => SizedBox(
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
                                  passwordController.text.trim().isEmpty ||
                                  confirmPasswordController.text
                                      .trim()
                                      .isEmpty) {
                                Get.snackbar(
                                  "Error",
                                  "Please fill all required fields",
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.red,
                                  colorText: Colors.white,
                                );

                                return;
                              }

                              if (passwordController.text !=
                                  confirmPasswordController.text) {
                                Get.snackbar(
                                  "Error",
                                  "Passwords do not match",
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.red,
                                  colorText: Colors.white,
                                );

                                return;
                              }

                              try {
                                loading.value = true;

                                await auth.signup(
                                  nameController.text.trim(),

                                  emailController.text.trim(),
                                  passwordController.text.trim(),
                                );

                                Get.snackbar(
                                  "Success",
                                  "Account created successfully",
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.green,
                                  colorText: Colors.white,
                                );

                                Get.back();
                              } on FirebaseAuthException catch (e) {
                                String message = "Signup failed";

                                if (e.code == 'email-already-in-use') {
                                  message = "This email is already registered";
                                } else if (e.code == 'weak-password') {
                                  message =
                                      "Password must be at least 6 characters";
                                } else if (e.code == 'invalid-email') {
                                  message = "Invalid email format";
                                } else {
                                  message = e.message ?? "Signup error";
                                }

                                Get.snackbar(
                                  "Signup Error",
                                  message,
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: Colors.red,
                                  colorText: Colors.white,
                                );
                              } finally {
                                loading.value = false;
                              }
                            },

                      child: loading.value
                          ? const CircularProgressIndicator(color: Colors.indigo)
                          : const Text(
                              "Sign Up",
                              style: TextStyle(fontSize: 16,color: Colors.white),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account?"),

                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: const Text("Login"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
