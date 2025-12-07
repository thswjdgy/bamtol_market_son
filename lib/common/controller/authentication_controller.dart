import 'package:get/get.dart';

class AuthenticationController extends GetxController {
  RxBool isLogined = false.obs;

  void authCheck() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    // 🔥 로그인 화면으로 이동하도록 false로 설정
    isLogined(false);
  }

  void login() {
    // 로그인 성공 시 호출
    isLogined(true);
  }

  void logout() {
    isLogined(false);
  }
}