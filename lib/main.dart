import 'package:bamtol_market_app/app.dart';
import 'package:bamtol_market_app/common/controller/authentication_controller.dart';
import 'package:bamtol_market_app/common/controller/data_load_controller.dart';
import 'package:bamtol_market_app/common/controller/bottom_nav_controller.dart';
import 'package:bamtol_market_app/common/controller/common_layout_controller.dart';
import 'package:bamtol_market_app/home/controller/home_controller.dart';
import 'package:bamtol_market_app/product/repository/product_repository.dart';
import 'package:bamtol_market_app/splash/controller/splash_controller.dart';
import 'package:bamtol_market_app/user/login/page/login_page.dart';
import 'package:bamtol_market_app/user/login/controller/login_controller.dart';
import 'package:bamtol_market_app/user/signup/page/signup_page.dart';
import 'package:bamtol_market_app/user/signup/controller/signup_controller.dart';

// 🔥 글쓰기 페이지 import
import 'package:bamtol_market_app/product/write/page/product_write_page.dart';
import 'package:bamtol_market_app/product/write/controller/product_write_controller.dart';

// ✅ Root 화면 import
import 'package:bamtol_market_app/root.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences prefs;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  
  // 🔥 시작하기 페이지 다시 보이도록 초기화 (테스트 후 이 줄 삭제 가능)
  await prefs.remove('hasSeenStartPage');

  // Firebase 초기화 제거 - 목업으로 동작

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: '당근마켓 클론코딩',
      initialRoute: '/',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          elevation: 0,
          color: Color(0xff212123),
          titleTextStyle: TextStyle(
            color: Colors.white,
          ),
        ),
        scaffoldBackgroundColor: const Color(0xff212123),
      ),

      // 기본 바인딩
      initialBinding: BindingsBuilder(() {
        Get.put(SplashController());
        Get.put(DataLoadController());
        Get.put(AuthenticationController());
        Get.put(BottomNavController());
        Get.put(CommonLayoutController());
        // 🔥 ProductRepository를 영구적으로 등록 (상품 데이터 유지)
        Get.put(ProductRepository(), permanent: true);
        // 🔥 HomeController 등록
        Get.put(HomeController(Get.find<ProductRepository>()), permanent: true);
      }),

      getPages: [
        // 메인 앱 (SplashPage 포함)
        GetPage(name: '/', page: () => const App()),

        // ✅ 홈 화면은 Root로 연결 (Root 안에서 HomePage + 하단바)
        GetPage(name: '/home', page: () => const Root()),

        // 로그인 화면
        GetPage(
          name: '/login',
          page: () => const LoginPage(),
          binding: BindingsBuilder(() {
            Get.lazyPut<LoginController>(() => LoginController());
          }),
        ),

        // 회원가입 화면
        GetPage(
          name: '/signup',
          page: () => const SignupPage(),
          binding: BindingsBuilder(() {
            Get.lazyPut<SignupController>(() => SignupController());
          }),
        ),

        // 글쓰기 페이지
        GetPage(
          name: '/product/write',
          page: () => const ProductWritePage(),
          binding: BindingsBuilder(() {
            Get.lazyPut<ProductWriteController>(() => ProductWriteController());
          }),
        ),
      ],
    );
  }
}
