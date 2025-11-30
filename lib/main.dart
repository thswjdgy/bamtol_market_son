import 'package:bamtol_market_app/firebase_options.dart';
import 'package:bamtol_market_app/app.dart';
import 'package:bamtol_market_app/common/controller/authentication_controller.dart';
import 'package:bamtol_market_app/common/controller/data_load_controller.dart';
import 'package:bamtol_market_app/common/controller/bottom_nav_controller.dart'; // ✅ 추가
import 'package:bamtol_market_app/home/page/home_page.dart';
import 'package:bamtol_market_app/splash/controller/splash_controller.dart';
import 'package:bamtol_market_app/user/login/page/login_page.dart';
import 'package:bamtol_market_app/user/login/controller/login_controller.dart';
import 'package:bamtol_market_app/user/signup/page/signup_page.dart';
import 'package:bamtol_market_app/user/signup/controller/signup_controller.dart';

// 🔥 글쓰기 페이지 import
import 'package:bamtol_market_app/product/write/page/product_write_page.dart';

// ✅ Root 화면 import
import 'package:bamtol_market_app/root.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences prefs;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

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
        Get.put(BottomNavController()); // ✅ 추가: Root에서 쓰는 컨트롤러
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
        ),
      ],
    );
  }
}
