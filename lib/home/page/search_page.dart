import 'dart:io';

import 'package:bamtol_market_app/common/components/app_font.dart';
import 'package:bamtol_market_app/common/enum/market_enum.dart';
import 'package:bamtol_market_app/common/model/product.dart';
import 'package:bamtol_market_app/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final HomeController _homeController = Get.find<HomeController>();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // 검색 페이지 진입 시 키보드 자동 표시
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _performSearch() {
    final keyword = _searchController.text.trim();
    _homeController.searchByKeyword(keyword);
  }

  void _clearSearch() {
    _searchController.clear();
    _homeController.searchByKeyword('');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            _homeController.exitSearchMode();
            Get.back();
          },
        ),
        title: _buildSearchField(),
        titleSpacing: 0,
        actions: [
          TextButton(
            onPressed: _performSearch,
            child: const AppFont(
              '검색',
              color: Color(0xffED7738),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 카테고리 필터
          _buildCategoryFilter(),
          // 검색 결과
          Expanded(child: _buildSearchResults()),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 40,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: const Color(0xff3C3C3E),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: _searchController,
        focusNode: _focusNode,
        style: const TextStyle(color: Colors.white, fontSize: 16),
        decoration: InputDecoration(
          hintText: '검색어를 입력하세요',
          hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
          prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
          suffixIcon: Obx(() => _homeController.searchKeyword.value.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
                  onPressed: _clearSearch,
                )
              : const SizedBox.shrink()),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => _performSearch(),
        onChanged: (value) {
          // 실시간 검색 (debounce 적용됨)
          _homeController.searchByKeyword(value);
        },
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildCategoryChip(null, '전체'),
          ...ProductCategoryType.values
              .where((e) => e != ProductCategoryType.none)
              .map((category) => _buildCategoryChip(category, category.name)),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(ProductCategoryType? category, String label) {
    return Obx(() {
      final isSelected = _homeController.selectedCategory.value == category;
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: GestureDetector(
          onTap: () => _homeController.setCategory(category),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xffED7738) : const Color(0xff3C3C3E),
              borderRadius: BorderRadius.circular(16),
            ),
            child: AppFont(
              label,
              size: 13,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ),
        ),
      );
    });
  }

  Widget _buildSearchResults() {
    return Obx(() {
      if (_homeController.isLoading.value && _homeController.productList.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(
            strokeWidth: 1,
            color: Color(0xffED7738),
          ),
        );
      }

      if (_homeController.productList.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 64,
                color: Colors.grey.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              AppFont(
                _homeController.searchKeyword.value.isEmpty
                    ? '검색어를 입력해주세요'
                    : '검색 결과가 없습니다',
                color: Colors.grey,
                size: 16,
              ),
            ],
          ),
        );
      }

      return ListView.separated(
        controller: _homeController.scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: _homeController.productList.length + 1,
        separatorBuilder: (context, index) => const Divider(
          color: Color(0xff3C3C3E),
          height: 20,
        ),
        itemBuilder: (context, index) {
          if (index == _homeController.productList.length) {
            return _homeController.isLoading.value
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
          return _buildProductItem(_homeController.productList[index]);
        },
      );
    });
  }

  Widget _buildProductItem(Product product) {
    return GestureDetector(
      onTap: () {
        // TODO: 상품 상세 페이지로 이동
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 이미지
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 100,
              height: 100,
              child: _buildProductImage(
                product.imageUrls?.isNotEmpty == true 
                    ? product.imageUrls!.first 
                    : null,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // 상품 정보
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppFont(
                  product.title ?? '제목 없음',
                  color: Colors.white,
                  size: 16,
                  maxLine: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                AppFont(
                  product.categoryType?.name ?? '',
                  color: Colors.grey,
                  size: 12,
                ),
                const SizedBox(height: 4),
                AppFont(
                  _formatPrice(product.productPrice, product.isFree),
                  color: Colors.white,
                  size: 15,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 4),
                if (product.status == ProductStatusType.reservation)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const AppFont(
                      '예약중',
                      color: Colors.green,
                      size: 11,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return Container(
        color: const Color(0xff3C3C3E),
        child: const Icon(Icons.image, color: Colors.grey),
      );
    }

    if (imageUrl.startsWith('/') || imageUrl.startsWith('C:') || imageUrl.startsWith('c:')) {
      return Image.file(
        File(imageUrl),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            color: const Color(0xff3C3C3E),
            child: const Icon(Icons.image_not_supported, color: Colors.grey),
          );
        },
      );
    }

    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: const Color(0xff3C3C3E),
          child: const Icon(Icons.image_not_supported, color: Colors.grey),
        );
      },
    );
  }

  String _formatPrice(int? price, bool? isFree) {
    if (isFree == true || price == 0) {
      return '나눔🧡';
    }
    final formatter = NumberFormat('#,###');
    return '${formatter.format(price)}원';
  }
}
