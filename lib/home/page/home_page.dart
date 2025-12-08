import 'dart:io';

import 'package:bamtol_market_app/common/components/app_font.dart';
import 'package:bamtol_market_app/common/model/product.dart';
import 'package:bamtol_market_app/home/controller/home_controller.dart';
import 'package:bamtol_market_app/home/page/search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: Get.width * 0.6,
        leading: Padding(
          padding: const EdgeInsets.only(left: 25),
          child: Row(children: [
            const AppFont(
              '아라동',
              fontWeight: FontWeight.bold,
              size: 20,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            SvgPicture.asset('assets/svg/icons/bottom_arrow.svg'),
          ]),
        ),
        actions: [
          // 🔥 검색 아이콘 클릭 시 검색 페이지로 이동
          GestureDetector(
            onTap: () {
              Get.to(() => const SearchPage());
            },
            child: SvgPicture.asset('assets/svg/icons/search.svg'),
          ),
          const SizedBox(width: 15),
          SvgPicture.asset('assets/svg/icons/list.svg'),
          const SizedBox(width: 15),
          SvgPicture.asset('assets/svg/icons/bell.svg'),
          const SizedBox(width: 25),
        ],
      ),
      body: const _ProductList(),
      floatingActionButton: GestureDetector(
        onTap: () async {
          var result = await Get.toNamed('/product/write');
          // 상품 등록 성공 시 목록 새로고침
          if (result != null) {
            controller.refresh();
          }
        },
        behavior: HitTestBehavior.translucent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: const Color(0xffED7738),
              ),
              child: Row(children: [
                SvgPicture.asset('assets/svg/icons/plus.svg'),
                const SizedBox(width: 6),
                const AppFont(
                  '글쓰기',
                  size: 16,
                  color: Colors.white,
                )
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductList extends GetView<HomeController> {
  const _ProductList();

  String _formatPrice(int? price, bool? isFree) {
    if (isFree == true || price == 0) {
      return '나눔🧡';
    }
    final formatter = NumberFormat('#,###');
    return '${formatter.format(price)}원';
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '';
    return DateFormat('yyyy.MM.dd').format(date);
  }

  Widget _buildProductImage(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return Container(
        color: const Color(0xff3C3C3E),
        child: const Icon(
          Icons.image,
          color: Colors.grey,
        ),
      );
    }

    // 로컬 파일 경로인지 확인
    if (imageUrl.startsWith('/') || imageUrl.startsWith('C:') || imageUrl.startsWith('c:')) {
      return Image.file(
        File(imageUrl),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: const Color(0xff3C3C3E),
            child: const Icon(
              Icons.image_not_supported,
              color: Colors.grey,
            ),
          );
        },
      );
    }

    // 네트워크 URL
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: const Color(0xff3C3C3E),
          child: const Icon(
            Icons.image_not_supported,
            color: Colors.grey,
          ),
        );
      },
    );
  }

  Widget _productOne(Product product) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(7),
          child: SizedBox(
            width: 100,
            height: 100,
            child: product.imageUrls != null && product.imageUrls!.isNotEmpty
                ? _buildProductImage(product.imageUrls!.first)
                : Container(
                    color: const Color(0xff3C3C3E),
                    child: const Icon(
                      Icons.image,
                      color: Colors.grey,
                    ),
                  ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 5),
              AppFont(
                product.title ?? '제목 없음',
                color: Colors.white,
                size: 16,
                maxLine: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),
              AppFont(
                '${product.owner?.nickname ?? 'unknown'} · ${_formatDate(product.createdAt)}',
                color: const Color(0xff878B93),
                size: 12,
              ),
              const SizedBox(height: 5),
              AppFont(
                _formatPrice(product.productPrice, product.isFree),
                size: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ],
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.productList.isEmpty && controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(
            strokeWidth: 1,
            color: Color(0xffED7738),
          ),
        );
      }

      if (controller.productList.isEmpty) {
        return const Center(
          child: AppFont(
            '등록된 상품이 없습니다.',
            color: Colors.grey,
            size: 16,
          ),
        );
      }

      return ListView.separated(
        controller: controller.scrollController,
        padding: const EdgeInsets.only(left: 25.0, top: 20, right: 25, bottom: 100),
        itemBuilder: (context, index) {
          if (index == controller.productList.length) {
            return controller.isLoading.value
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(
                        strokeWidth: 1,
                        color: Color(0xffED7738),
                      ),
                    ),
                  )
                : const SizedBox.shrink();
          }
          return _productOne(controller.productList[index]);
        },
        separatorBuilder: (context, index) => const Padding(
          padding: EdgeInsets.symmetric(vertical: 10.0),
          child: Divider(
            color: Color(0xff3C3C3E),
          ),
        ),
        itemCount: controller.productList.length + 1,
      );
    });
  }
}