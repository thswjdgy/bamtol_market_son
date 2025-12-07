import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
// ---------------------------
// Firebase 없이 목업으로 사용하기 위해 import만 주석 처리
// ---------------------------
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'package:get/get.dart';

class AuthenticationRepository extends GetxService {
  // ---------------------------
  // Firebase 없이 목업으로 동작
  // ---------------------------
  AuthenticationRepository();


  // ---------------------------
  // Google 로그인 목업
  // ---------------------------
  Future<void> signInWithGoogle() async {
    // Firebase 없이 실행되도록 더미 동작
    await Future.delayed(const Duration(milliseconds: 300));
    // 목업: Google 로그인 성공 시뮬레이션
  }

  // ---------------------------
  // 유틸리티 함수 (책 코드 유지)
  // ---------------------------
  String generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)])
        .join();
  }

  String sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // ---------------------------
  // Apple 로그인 목업
  // ---------------------------
  Future<void> signInWithApple() async {
    await Future.delayed(const Duration(milliseconds: 300));
    // 목업: Apple 로그인 성공 시뮬레이션
  }

  // ---------------------------
  // 로그아웃 목업
  // ---------------------------
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    // 목업: 로그아웃 성공 시뮬레이션
  }
}
