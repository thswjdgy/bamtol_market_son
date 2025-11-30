import 'package:get/get.dart';

class UserRepository extends GetxService {
  // 🔥 FirebaseFirestore 제거 → 아무것도 받지 않도록 변경
  UserRepository();

  /// ---------------------------
  /// uid로 유저 한 명 찾기 (목업)
  /// 원래: Future<UserModel?>
  /// 지금: UserModel을 안 쓰므로 Future<dynamic>
  /// ---------------------------
  Future<dynamic> findUserOne(String uid) async {
    // Firebase 없이 실행 → 항상 null 반환
    await Future.delayed(const Duration(milliseconds: 200));
    return null;
  }

  /// ---------------------------
  /// 닉네임 중복 체크 (목업)
  /// ---------------------------
  Future<bool> checkDuplicationNickName(String nickname) async {
    // 닉네임이 비어있으면 false, 아니면 항상 true 로 가정
    await Future.delayed(const Duration(milliseconds: 200));
    if (nickname.trim().isEmpty) return false;
    return true;
  }

  /// ---------------------------
  /// 회원가입 (목업)
  /// 원래: UserModel user → Firestore 저장
  /// 지금: dynamic user 받아서 항상 성공한 것처럼 더미 id 반환
  /// ---------------------------
  Future<String?> signup(dynamic user) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return 'mock-user-id'; // 더미 회원가입 성공
  }
}
