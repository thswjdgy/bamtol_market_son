import 'package:bamtol_market_app/common/enum/market_enum.dart';
import 'package:bamtol_market_app/common/model/product.dart';
import 'package:bamtol_market_app/common/model/product_search_option.dart';
import 'package:bamtol_market_app/product/repository/product_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final ProductRepository _productRepository;
  HomeController(this._productRepository);
  
  RxList<Product> productList = <Product>[].obs;
  ScrollController scrollController = ScrollController();
  ProductSearchOption searchOption = ProductSearchOption(
    status: const [
      ProductStatusType.sale,
      ProductStatusType.reservation,
    ],
  );
  RxBool isLoading = false.obs;
  
  // 🔥 검색 조건 관련
  Rx<ProductCategoryType?> selectedCategory = Rx<ProductCategoryType?>(null);
  RxString searchKeyword = ''.obs;
  RxBool showOnlySale = true.obs; // 판매중만 보기
  RxBool isSearchMode = false.obs; // 검색 모드 여부

  @override
  void onInit() {
    super.onInit();
    _loadProductList();
    _event();
  }

  void _event() {
    scrollController.addListener(() {
      if (scrollController.offset >
              scrollController.position.maxScrollExtent - 100 &&
          searchOption.lastIndex != null &&
          !isLoading.value) {
        _loadProductList();
      }
    });
  }

  void _initData() {
    searchOption = searchOption.copyWith(clearLastIndex: true);
    productList.clear();
  }

  @override
  void refresh() async {
    _initData();
    await _loadProductList();
  }

  Future<void> _loadProductList() async {
    isLoading(true);
    var result = await _productRepository.getProducts(searchOption);
    if (result.lastIndex != null) {
      searchOption = searchOption.copyWith(lastIndex: result.lastIndex);
    } else {
      searchOption = searchOption.copyWith(clearLastIndex: true);
    }
    productList.addAll(result.list);
    isLoading(false);
  }

  // 🔥 카테고리 필터 변경
  void setCategory(ProductCategoryType? category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  // 🔥 판매중만 보기 토글
  void toggleShowOnlySale(bool value) {
    showOnlySale.value = value;
    _applyFilters();
  }

  // 🔥 검색어로 검색 실행
  void searchByKeyword(String keyword) {
    searchKeyword.value = keyword;
    isSearchMode.value = keyword.isNotEmpty;
    _applyFilters();
  }

  // 🔥 필터 적용
  void _applyFilters() {
    // 상태 필터
    List<ProductStatusType> statusFilter;
    if (showOnlySale.value) {
      statusFilter = [ProductStatusType.sale, ProductStatusType.reservation];
    } else {
      statusFilter = [
        ProductStatusType.sale,
        ProductStatusType.reservation,
        ProductStatusType.soldOut,
      ];
    }

    searchOption = ProductSearchOption(
      status: statusFilter,
      keyword: searchKeyword.value.isEmpty ? null : searchKeyword.value,
      category: selectedCategory.value,
      lastIndex: null,
    );

    productList.clear();
    _loadProductList();
  }

  // 🔥 검색 모드 종료
  void exitSearchMode() {
    isSearchMode.value = false;
    searchKeyword.value = '';
    selectedCategory.value = null;
    _applyFilters();
  }

  // 🔥 필터 초기화
  void resetFilters() {
    selectedCategory.value = null;
    searchKeyword.value = '';
    showOnlySale.value = true;
    isSearchMode.value = false;
    _applyFilters();
  }
}