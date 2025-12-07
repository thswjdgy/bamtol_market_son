import 'package:bamtol_market_app/common/components/app_font.dart';
import 'package:bamtol_market_app/common/components/btn.dart';
import 'package:bamtol_market_app/common/controller/authentication_controller.dart';
import 'package:bamtol_market_app/user/signup/controller/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupPage extends GetWidget<SignupController> {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 99,
              height: 116,
              child: Image.asset('assets/images/logo_simbol.png'),
            ),
            const SizedBox(height: 35),
            Obx(
              () => TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: '닉네임',
                  errorText: controller.errorMessage.value,
                  hintStyle: const TextStyle(color: Color(0xff6D7179)),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff6D7179)),
                  ),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xff6D7179)),
                  ),
                  errorBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                  ),
                  focusedErrorBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                  ),
                ),
                onChanged: controller.changeNickName,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 25,
          vertical: 20 + MediaQuery.of(context).padding.bottom,
        ),
        child: Obx(
          () => Btn(
            onTap: () async {
              if (!controller.isPossibleUseNickName.value) return;
              var result = await controller.signup();
              if (result != null) {
                // 🔥 회원가입 성공 → 로그인 상태 설정 → 홈 화면으로 이동
                Get.find<AuthenticationController>().login();
                Get.offAllNamed('/home');
              }
            },
            padding: const EdgeInsets.symmetric(vertical: 17),
            color: controller.isPossibleUseNickName.value
                ? const Color(0xffED7738)
                : Colors.grey.withOpacity(0.9),
            child: const AppFont(
              '회원가입',
              align: TextAlign.center,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
