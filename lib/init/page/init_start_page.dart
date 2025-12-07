import 'package:bamtol_market_app/common/components/app_font.dart';
import 'package:bamtol_market_app/common/components/btn.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InitStartPage extends StatelessWidget {
  final Function() onStart;
  const InitStartPage({super.key, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 당근 로고
              SizedBox(
                width: 99,
                height: 116,
                child: Image.asset(
                  'assets/images/logo_simbol.png',
                ),
              ),
              const SizedBox(height: 40),
              // 타이틀
              const AppFont(
                '당신 근처의 당근마켓',
                fontWeight: FontWeight.bold,
                size: 20,
              ),
              const SizedBox(height: 15),
              // 설명 텍스트
              AppFont(
                '중고 거래부터 동네 정보까지,\n지금 내 동네를 선택하고 시작해보세요!',
                align: TextAlign.center,
                size: 16,
                color: Colors.white.withValues(alpha: 0.6),
              ),
              const SizedBox(height: 20),
              // 국가 선택 버튼
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const AppFont(
                      '한국',
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white.withValues(alpha: 0.6),
                      size: 18,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: 25,
          right: 25,
          bottom: 15 + Get.mediaQuery.padding.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 시작하기 버튼
            SizedBox(
              width: double.infinity,
              child: Btn(
                onTap: onStart,
                child: const AppFont(
                  '시작하기',
                  align: TextAlign.center,
                  size: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 15),
            // 로그인 텍스트
            GestureDetector(
              onTap: () {
                // 이미 계정이 있는 경우 로그인 페이지로 이동
                Get.toNamed('/login');
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppFont(
                    '계정이 있으신가요? ',
                    size: 14,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                  const AppFont(
                    '로그인',
                    size: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}