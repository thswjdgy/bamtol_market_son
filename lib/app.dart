import 'package:bamtol_market_app/main.dart';
import 'package:bamtol_market_app/init/page/init_start_page.dart';
import 'package:bamtol_market_app/splash/page/splash_page.dart';
import 'package:flutter/material.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  // 🔥 시작하기 페이지를 봤는지 여부 (false = 아직 안 봄 → 시작하기 페이지 표시)
  late bool hasSeenStartPage;

  @override
  void initState() {
    super.initState();
    // 🔥 기본값 false: 처음 앱 실행 시 시작하기 페이지 표시
    hasSeenStartPage = prefs.getBool('hasSeenStartPage') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    // 🔥 시작하기 페이지를 아직 안 봤으면 InitStartPage 표시
    if (!hasSeenStartPage) {
      return InitStartPage(
        onStart: () {
          setState(() {
            hasSeenStartPage = true;
          });
          prefs.setBool('hasSeenStartPage', true);
        },
      );
    }
    return const SplashPage();
  }
}