import 'dart:io';

import 'package:bamtol_market_app/common/components/app_font.dart';
import 'package:bamtol_market_app/common/components/product_category_selector.dart';
import 'package:bamtol_market_app/common/components/trade_location_map.dart';
import 'package:bamtol_market_app/common/enum/market_enum.dart';
import 'package:bamtol_market_app/common/layout/common_layout.dart';
import 'package:bamtol_market_app/product/write/controller/product_write_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProductWritePage extends GetView<ProductWriteController> {
  const ProductWritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonLayout(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: Get.back,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: SvgPicture.asset('assets/svg/icons/close.svg'),
          ),
        ),
        centerTitle: true,
        title: const AppFont(
          '내 물건 팔기',
          fontWeight: FontWeight.bold,
          size: 18,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // 상품 이미지 섹션
                    _SectionTitle(title: '상품 이미지'),
                    const SizedBox(height: 10),
                    _PhotoSelectedView(),
                    const SizedBox(height: 25),
                    
                    // 제목 섹션
                    _SectionTitle(title: '제목'),
                    const SizedBox(height: 10),
                    _ProductTitleView(),
                    const SizedBox(height: 25),
                    
                    // 카테고리 섹션
                    _SectionTitle(title: '카테고리'),
                    const SizedBox(height: 10),
                    _CategorySelectView(),
                    const SizedBox(height: 25),
                    
                    // 가격 섹션
                    _SectionTitle(title: '가격'),
                    const SizedBox(height: 10),
                    _PriceSettingView(),
                    const SizedBox(height: 25),
                    
                    // 자세한 설명 섹션
                    _SectionTitle(title: '자세한 설명'),
                    const SizedBox(height: 10),
                    _ProductDescription(),
                    const SizedBox(height: 25),
                    
                    // 거래 희망 장소 섹션
                    _SectionTitle(title: '거래 희망 장소'),
                    const SizedBox(height: 10),
                    _HopeTradeLocationMap(),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
          // 하단 작성 완료 버튼
          _SubmitButton(),
        ],
      ),
    );
  }
}

// 섹션 제목 위젯
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return AppFont(
      title,
      size: 16,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    );
  }
}

// 하단 작성 완료 버튼
class _SubmitButton extends GetView<ProductWriteController> {
  const _SubmitButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).padding.bottom + 15,
        top: 15,
      ),
      decoration: const BoxDecoration(
        color: Color(0xff212123),
        border: Border(
          top: BorderSide(color: Color(0xff3C3C3E)),
        ),
      ),
      child: Obx(
        () => GestureDetector(
          onTap: () {
            if (controller.isPossibleSubmit.value) {
              controller.submit();
            }
          },
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: controller.isPossibleSubmit.value
                  ? const Color(0xffED7738)
                  : const Color(0xff3C3C3E),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: AppFont(
                '작성 완료',
                size: 16,
                fontWeight: FontWeight.bold,
                color: controller.isPossibleSubmit.value
                    ? Colors.white
                    : const Color(0xff6D7179),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HopeTradeLocationMap extends GetView<ProductWriteController> {
  const _HopeTradeLocationMap();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        var result = await Get.to<Map<String, dynamic>?>(
          TradeLocationMap(
            label: controller.tradeLocationLabel.value,
            location: controller.tradeLocation.value,
          ),
        );
        if (result != null) {
          controller.changeTradeLocationMap(result);
        }
      },
      behavior: HitTestBehavior.translucent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xff2C2C2E),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xff3C3C3E)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Obx(
                () => AppFont(
                  controller.tradeLocationLabel.value.isEmpty
                      ? '장소를 선택해주세요'
                      : controller.tradeLocationLabel.value,
                  size: 14,
                  color: controller.tradeLocationLabel.value.isEmpty
                      ? const Color(0xff6D7179)
                      : Colors.white,
                ),
              ),
            ),
            Obx(
              () => controller.tradeLocationLabel.value.isEmpty
                  ? SvgPicture.asset('assets/svg/icons/right.svg')
                  : GestureDetector(
                      onTap: () {
                        controller.clearWantTradeLocation();
                      },
                      child: const Icon(
                        Icons.close,
                        color: Color(0xff6D7179),
                        size: 20,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductDescription extends GetView<ProductWriteController> {
  const _ProductDescription();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff2C2C2E),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xff3C3C3E)),
      ),
      child: TextField(
        style: const TextStyle(color: Colors.white, fontSize: 14),
        maxLines: 5,
        decoration: const InputDecoration(
          hintText: '올릴 게시글 내용을 작성해주세요.',
          hintStyle: TextStyle(color: Color(0xff6D7179), fontSize: 14),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(15),
        ),
        onChanged: controller.changeDescription,
      ),
    );
  }
}

class _PriceSettingView extends GetView<ProductWriteController> {
  const _PriceSettingView();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: const Color(0xff2C2C2E),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xff3C3C3E)),
          ),
          child: TextField(
            style: const TextStyle(color: Colors.white, fontSize: 14),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^[0-9]+$'))
            ],
            decoration: const InputDecoration(
              hintText: '가격을 입력해주세요',
              hintStyle: TextStyle(color: Color(0xff6D7179), fontSize: 14),
              prefixText: '₩ ',
              prefixStyle: TextStyle(color: Colors.white, fontSize: 14),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(15),
            ),
            onChanged: controller.changePrice,
          ),
        ),
        const SizedBox(height: 10),
        Obx(
          () => GestureDetector(
            onTap: controller.changeIsFreeProduct,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xff2C2C2E),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: controller.isFree.value
                      ? const Color(0xffED7738)
                      : const Color(0xff3C3C3E),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    controller.isFree.value
                        ? Icons.check_box
                        : Icons.check_box_outline_blank,
                    color: controller.isFree.value
                        ? const Color(0xffED7738)
                        : const Color(0xff6D7179),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  const AppFont(
                    '가격 제안받기',
                    size: 14,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CategorySelectView extends GetView<ProductWriteController> {
  const _CategorySelectView();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        var selectedCategoryType = await Get.dialog<ProductCategoryType?>(
          ProductCategorySelector(
            initType: controller.categoryType.value,
          ),
        );
        if (selectedCategoryType != null) {
          controller.changeCategoryType(selectedCategoryType);
        }
      },
      behavior: HitTestBehavior.translucent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xff2C2C2E),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xff3C3C3E)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(
              () => AppFont(
                controller.categoryType.value == null ||
                        controller.categoryType.value == ProductCategoryType.none
                    ? '카테고리 선택'
                    : controller.categoryType.value!.name,
                size: 14,
                color: controller.categoryType.value == null ||
                        controller.categoryType.value == ProductCategoryType.none
                    ? const Color(0xff6D7179)
                    : Colors.white,
              ),
            ),
            SvgPicture.asset('assets/svg/icons/right.svg'),
          ],
        ),
      ),
    );
  }
}

class _ProductTitleView extends GetView<ProductWriteController> {
  const _ProductTitleView();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff2C2C2E),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xff3C3C3E)),
      ),
      child: TextField(
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: const InputDecoration(
          hintText: '제목을 입력해주세요',
          hintStyle: TextStyle(color: Color(0xff6D7179), fontSize: 14),
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(15),
        ),
        onChanged: controller.changeTitle,
      ),
    );
  }
}

class _PhotoSelectedView extends GetView<ProductWriteController> {
  const _PhotoSelectedView();

  Future<void> _pickMultipleImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    for (var image in images) {
      if (controller.selectedImages.length < 10) {
        controller.addImage(File(image.path));
      }
    }
  }

  Widget _photoSelectIcon() {
    return GestureDetector(
      onTap: _pickMultipleImages,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: const Color(0xff2C2C2E),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xff3C3C3E)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.camera_alt_outlined,
              color: Color(0xff6D7179),
              size: 28,
            ),
            const SizedBox(height: 5),
            const AppFont(
              '사진 추가',
              size: 11,
              color: Color(0xff6D7179),
            ),
          ],
        ),
      ),
    );
  }

  Widget _selectedImageList() {
    return Container(
      margin: const EdgeInsets.only(left: 10),
      height: 80,
      child: Obx(
        () => ListView.builder(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return Stack(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  margin: const EdgeInsets.only(right: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      controller.selectedImages[index],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 5,
                  right: 15,
                  child: GestureDetector(
                    onTap: () {
                      controller.deleteImage(index);
                    },
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 14,
                      ),
                    ),
                  ),
                ),
                // 첫 번째 이미지 표시
                if (index == 0)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 10,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xffED7738),
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: const AppFont(
                        '대표',
                        size: 10,
                        color: Colors.white,
                        align: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            );
          },
          itemCount: controller.selectedImages.length,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _photoSelectIcon(),
        Expanded(child: _selectedImageList()),
      ],
    );
  }
}
