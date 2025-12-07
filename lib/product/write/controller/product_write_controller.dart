import 'dart:io';

import 'package:bamtol_market_app/common/components/app_font.dart';
import 'package:bamtol_market_app/common/controller/common_layout_controller.dart';
import 'package:bamtol_market_app/common/enum/market_enum.dart';
import 'package:bamtol_market_app/common/model/product.dart';
import 'package:bamtol_market_app/product/repository/product_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

class ProductWriteController extends GetxController {
  // 🔹 상품 정보(목업용 필드들)
  RxString title = ''.obs;
  RxInt price = 0.obs;
  RxBool isFree = false.obs;
  Rx<ProductCategoryType?> categoryType = Rx<ProductCategoryType?>(ProductCategoryType.none);
  RxString description = ''.obs;
  RxString tradeLocationLabel = ''.obs;
  Rxn<LatLng> tradeLocation = Rxn<LatLng>();

  // 🔹 이미지 / 전송 가능 여부 (File로 변경)
  RxBool isPossibleSubmit = false.obs;
  RxList<File> selectedImages = <File>[].obs;

  ProductWriteController();

  @override
  void onInit() {
    super.onInit();

    // 필드들이 변경될 때마다, 전송 가능 여부 체크
    everAll(
      [title, price, isFree, categoryType, description, tradeLocationLabel],
      (_) => _isValidSubmitPossible(),
    );
  }

  void _isValidSubmitPossible() {
    if (selectedImages.isNotEmpty &&
        price.value >= 0 &&
        title.value.trim().isNotEmpty) {
      isPossibleSubmit(true);
    } else {
      isPossibleSubmit(false);
    }
  }

  // -------------------------
  //  변경 메서드들
  // -------------------------
  void changeSelectedImages(List<File>? images) {
    selectedImages.value = images ?? [];
    _isValidSubmitPossible();
  }

  void addImage(File image) {
    if (selectedImages.length < 10) {
      selectedImages.add(image);
      _isValidSubmitPossible();
    }
  }

  void deleteImage(int index) {
    selectedImages.removeAt(index);
    _isValidSubmitPossible();
  }

  void changeTitle(String value) {
    title(value);
  }

  void changeCategoryType(ProductCategoryType? type) {
    categoryType(type);
  }

  void changePrice(String value) {
    // 빈 문자열 처리
    if (value.isEmpty) {
      price(0);
      _isValidSubmitPossible();
      return;
    }
    
    // 숫자만 허용
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) return;

    final parsed = int.parse(value);
    price(parsed);
    isFree(parsed == 0);
    _isValidSubmitPossible();
  }

  void changeIsFreeProduct() {
    isFree.toggle();
    if (isFree.value) {
      price(0);
    }
    _isValidSubmitPossible();
  }

  void changeDescription(String value) {
    description(value);
  }

  void changeTradeLocationMap(Map<String, dynamic> mapInfo) {
    tradeLocationLabel(mapInfo['label'] ?? '');
    tradeLocation(mapInfo['location'] as LatLng?);
  }

  void clearWantTradeLocation() {
    tradeLocationLabel('');
    tradeLocation(null);
  }

  // -------------------------
  //  이미지 업로드 (로컬 파일 경로 사용)
  // -------------------------
  Future<List<String>> uploadImages(List<File> images) async {
    // 이미지 업로드 시뮬레이션
    await Future.delayed(Duration(milliseconds: 300 * images.length));

    // 실제 선택한 이미지의 로컬 파일 경로 반환
    return images.map((file) => file.path).toList();
  }

  // -------------------------
  //  등록
  // -------------------------
  Future<void> submit() async {
    if (!isPossibleSubmit.value) return;

    CommonLayoutController.to.loading(true);

    // 이미지 업로드
    final downloadUrls = await uploadImages(selectedImages);

    // Product 모델 생성
    final newProduct = Product(
      title: title.value,
      productPrice: price.value,
      isFree: isFree.value,
      categoryType: categoryType.value,
      description: description.value,
      wantTradeLocationLabel: tradeLocationLabel.value,
      wantTradeLocation: tradeLocation.value,
      imageUrls: downloadUrls,
      owner: UserModel(
        uid: 'current_user',
        nickname: 'test',
        profileUrl: null,
      ),
    );

    // ProductRepository에 상품 추가
    final productRepository = Get.find<ProductRepository>();
    await productRepository.addProduct(newProduct);

    // 데이터베이스 저장 시뮬레이션
    await Future.delayed(const Duration(milliseconds: 500));

    CommonLayoutController.to.loading(false);

    // 성공 다이얼로그
    await showDialog(
      context: Get.context!,
      builder: (context) {
        return CupertinoAlertDialog(
          content: const AppFont(
            '물건이 등록되었습니다.',
            color: Colors.black,
            size: 16,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
              },
              child: const AppFont(
                '확인',
                size: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        );
      },
    );

    // 작성 페이지 종료 + true 반환 (홈에서 새로고침 트리거)
    Get.back(result: true);
  }
}
