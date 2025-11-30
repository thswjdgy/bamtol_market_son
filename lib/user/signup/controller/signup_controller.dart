import 'package:get/get.dart';

class SignupController extends GetxController {
  // 사용자가 입력한 닉네임
  RxString userNickName = ''.obs;

  // 닉네임 사용 가능 여부
  RxBool isPossibleUseNickName = true.obs;

  @override
  void onInit() {
    super.onInit();

    debounce(
      userNickName,
      (value) {
        // 닉네임이 1글자 이상이면 사용 가능, 아니면 불가능
        if (value.toString().trim().isEmpty) {
          isPossibleUseNickName(false);
        } else {
          isPossibleUseNickName(true);
        }
      },
      time: const Duration(milliseconds: 500),
    );
  }

  // 닉네임 입력 시 호출
  void changeNickName(String nickName) {
    userNickName(nickName);
  }

  // 🔥 회원가입 목업 함수
  Future<String?> signup() async {
    // 실제 회원가입 안 하고, 약간의 지연만 준 뒤에
    // "성공했다"는 의미로 더미 uid 반환
    await Future.delayed(const Duration(milliseconds: 200));

    const dummyUid = 'mock-uid';
    return dummyUid;
  }
}
