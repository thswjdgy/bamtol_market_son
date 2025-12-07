import 'package:get/get.dart';

class SignupController extends GetxController {
  // 사용자가 입력한 닉네임
  RxString userNickName = ''.obs;

  // 닉네임 사용 가능 여부
  RxBool isPossibleUseNickName = false.obs;

  // 에러 메시지
  RxnString errorMessage = RxnString(null);

  @override
  void onInit() {
    super.onInit();

    debounce(
      userNickName,
      (value) {
        final nickname = value.toString().trim();
        // 닉네임이 비어있으면 에러 메시지 표시
        if (nickname.isEmpty) {
          isPossibleUseNickName(false);
          errorMessage('닉네임을 입력해주세요.');
        } else {
          isPossibleUseNickName(true);
          errorMessage(null);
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
    // 닉네임이 비어있으면 회원가입 불가
    if (userNickName.value.trim().isEmpty) {
      errorMessage('닉네임을 입력해주세요.');
      isPossibleUseNickName(false);
      return null;
    }

    // 실제 회원가입 안 하고, 약간의 지연만 준 뒤에
    // "성공했다"는 의미로 더미 uid 반환
    await Future.delayed(const Duration(milliseconds: 200));

    const dummyUid = 'mock-uid';
    return dummyUid;
  }
}
