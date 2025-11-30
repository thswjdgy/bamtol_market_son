import 'package:bamtol_market_app/common/components/app_font.dart';
import 'package:flutter/material.dart';

class ProductWritePage extends StatelessWidget {
  const ProductWritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: AppFont('상품등록'),
      ),
    );
  }
}