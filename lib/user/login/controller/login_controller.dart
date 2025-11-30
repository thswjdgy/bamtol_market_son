import 'package:get/get.dart';

class LoginController extends GetxController {
  // 🔥 Firebase 없이 목업으로만 동작

  void googleLogin() {
    // 원래는 AuthenticationRepository.signInWithGoogle() 호출하는 자리
    // 지금은 로그인 성공한 것처럼 홈으로 이동
    Get.offNamed('/home');
  }

  void appleLogin() {
    // 원래는 AuthenticationRepository.signInWithApple() 호출하는 자리
    Get.offNamed('/home');
  }
}
