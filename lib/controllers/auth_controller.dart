import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:todo_app/screens/home_screen.dart';

class AuthController extends GetxController {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  var user = Rxn<User>();

  @override
  void onInit() {
    
    user.bindStream(_auth.authStateChanges());
    super.onInit();
  }

  Future login(String email, String password) async {
    await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Future signup(String email, String password) async {
  //   await _auth.createUserWithEmailAndPassword(
  //     email: email,
  //     password: password,
  //   );
  //       Get.offAll(() => HomeScreen());

  // }
  Future signup(String name, String email, String password) async {

  final credential = await _auth.createUserWithEmailAndPassword(
    email: email,
    password: password,
  );

  await credential.user?.updateDisplayName(name);

   await credential.user?.reload();

  user.value = _auth.currentUser;

        Get.offAll(() => HomeScreen());
}

  Future logout() async {
    await _auth.signOut();
        Get.offAllNamed('/login');

  }
}