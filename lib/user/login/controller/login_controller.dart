import 'package:get/get.dart';

class LoginController extends GetxController {
  // 🔥 Firebase 없이 목업으로만 동작

  void googleLogin() {
    // 원래는 AuthenticationRepository.signInWithGoogle() 호출하는 자리
    // 🔥 로그인 후 회원가입 화면으로 이동
    Get.toNamed('/signup');
  }

  void appleLogin() {
    // 원래는 AuthenticationRepository.signInWithApple() 호출하는 자리
    // 🔥 로그인 후 회원가입 화면으로 이동
    Get.toNamed('/signup');
  }
}
