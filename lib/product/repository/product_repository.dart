import 'package:bamtol_market_app/common/enum/market_enum.dart';
import 'package:bamtol_market_app/common/model/product.dart';
import 'package:bamtol_market_app/common/model/product_search_option.dart';
import 'package:get/get.dart';

/// 상품 검색 결과
class ProductSearchResult {
  final List<Product> list;
  final int? lastIndex;

  ProductSearchResult({
    required this.list,
    this.lastIndex,
  });
}

/// 목업 상품 리포지토리 (Firebase 없이 동작)
class ProductRepository extends GetxService {
  // 메모리에 저장되는 목업 상품 리스트
  final List<Product> _mockProducts = [];
  
  ProductRepository() {
    // 초기 목업 데이터 생성
    _initMockData();
  }

  void _initMockData() {
    // 샘플 이미지 URL들
    final sampleImages = [
      'https://cdn.kgmaeil.net/news/photo/202007/245825_49825_2217.jpg',
      'https://picsum.photos/seed/product1/400/400',
      'https://picsum.photos/seed/product2/400/400',
      'https://picsum.photos/seed/product3/400/400',
    ];

    // 초기 목업 상품들
    final mockData = [
      {
        'title': '데이터 갱신 테스트',
        'price': 1000000,
        'isFree': false,
        'description': '테스트 상품입니다.',
        'category': ProductCategoryType.digital,
        'image': sampleImages[0],
      },
      {
        'title': '가격 표기 테스트',
        'price': 500000,
        'isFree': false,
        'description': '가격 테스트 상품입니다.',
        'category': ProductCategoryType.householdAppliances,
        'image': sampleImages[1],
      },
      {
        'title': '미비한 데이터 체움',
        'price': 0,
        'isFree': true,
        'description': '나눔 상품입니다.',
        'category': ProductCategoryType.etc,
        'image': sampleImages[2],
      },
    ];

    for (int i = 0; i < mockData.length; i++) {
      final data = mockData[i];
      _mockProducts.add(Product(
        docId: 'mock_${DateTime.now().millisecondsSinceEpoch}_$i',
        title: data['title'] as String,
        productPrice: data['price'] as int,
        isFree: data['isFree'] as bool,
        description: data['description'] as String,
        categoryType: data['category'] as ProductCategoryType,
        imageUrls: [data['image'] as String],
        status: ProductStatusType.sale,
        createdAt: DateTime.now().subtract(Duration(days: i)),
        updatedAt: DateTime.now().subtract(Duration(days: i)),
        viewCount: 0,
        owner: UserModel(
          uid: 'test_user',
          nickname: 'test',
          profileUrl: null,
        ),
        likers: [],
      ));
    }
  }

  /// 상품 목록 조회 (페이징 지원)
  Future<ProductSearchResult> getProducts(ProductSearchOption option) async {
    // 네트워크 지연 시뮬레이션
    await Future.delayed(const Duration(milliseconds: 500));

    const pageSize = 10;
    final startIndex = option.lastIndex ?? 0;
    
    // 상태 필터링
    var filteredProducts = _mockProducts.where((product) {
      if (option.status != null && option.status!.isNotEmpty) {
        return option.status!.contains(product.status);
      }
      return true;
    }).toList();

    // 최신순 정렬
    filteredProducts.sort((a, b) => 
      (b.createdAt ?? DateTime.now()).compareTo(a.createdAt ?? DateTime.now()));

    // 페이징
    final endIndex = (startIndex + pageSize).clamp(0, filteredProducts.length);
    final hasMore = endIndex < filteredProducts.length;
    
    final resultList = startIndex < filteredProducts.length
        ? filteredProducts.sublist(startIndex, endIndex)
        : <Product>[];

    return ProductSearchResult(
      list: resultList,
      lastIndex: hasMore ? endIndex : null,
    );
  }

  /// 상품 추가 (글쓰기 완료 후 호출)
  Future<Product> addProduct(Product product) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final newProduct = Product(
      docId: 'mock_${DateTime.now().millisecondsSinceEpoch}',
      title: product.title,
      productPrice: product.productPrice,
      isFree: product.isFree,
      description: product.description,
      categoryType: product.categoryType,
      imageUrls: product.imageUrls,
      status: ProductStatusType.sale,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      viewCount: 0,
      owner: product.owner ?? UserModel(
        uid: 'current_user',
        nickname: 'test',
        profileUrl: null,
      ),
      wantTradeLocation: product.wantTradeLocation,
      wantTradeLocationLabel: product.wantTradeLocationLabel,
      likers: [],
    );
    
    // 리스트 맨 앞에 추가
    _mockProducts.insert(0, newProduct);
    
    return newProduct;
  }

  /// 모든 상품 가져오기 (새로고침용)
  List<Product> getAllProducts() {
    return List.from(_mockProducts);
  }
}
