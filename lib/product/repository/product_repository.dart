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
      'https://picsum.photos/seed/product1/400/400',
      'https://picsum.photos/seed/product2/400/400',
      'https://picsum.photos/seed/product3/400/400',
      'https://picsum.photos/seed/product4/400/400',
      'https://picsum.photos/seed/product5/400/400',
      'https://picsum.photos/seed/product6/400/400',
      'https://picsum.photos/seed/product7/400/400',
      'https://picsum.photos/seed/product8/400/400',
      'https://picsum.photos/seed/product9/400/400',
      'https://picsum.photos/seed/product10/400/400',
    ];

    // 10개의 목업 상품들
    final mockData = [
      {
        'title': '아이폰 15 Pro 256GB',
        'price': 1200000,
        'isFree': false,
        'description': '거의 새것 같은 아이폰 15 Pro입니다. 케이스 사용으로 외관 깨끗합니다.',
        'category': ProductCategoryType.digital,
        'status': ProductStatusType.sale,
      },
      {
        'title': '삼성 갤럭시 버즈2 프로',
        'price': 80000,
        'isFree': false,
        'description': '몇 번 사용 안 한 버즈입니다. 정품입니다.',
        'category': ProductCategoryType.digital,
        'status': ProductStatusType.sale,
      },
      {
        'title': '나이키 에어맥스 270 사이즈 270',
        'price': 50000,
        'isFree': false,
        'description': '편하고 쿠션감 좋은 운동화입니다.',
        'category': ProductCategoryType.menFashion,
        'status': ProductStatusType.sale,
      },
      {
        'title': '무료 나눔) 어린이 그림책 세트',
        'price': 0,
        'isFree': true,
        'description': '아이가 커서 무료로 나눔합니다.',
        'category': ProductCategoryType.books,
        'status': ProductStatusType.sale,
      },
      {
        'title': 'LG 스탠바이미 27인치',
        'price': 700000,
        'isFree': false,
        'description': '이동식 모니터입니다. 상태 좋아요.',
        'category': ProductCategoryType.householdAppliances,
        'status': ProductStatusType.reservation,
      },
      {
        'title': '칠핑 텐트 4인용',
        'price': 150000,
        'isFree': false,
        'description': '가족 칠핑용 텐트입니다. 2회 사용.',
        'category': ProductCategoryType.sports,
        'status': ProductStatusType.sale,
      },
      {
        'title': '다이슨 에어랩 컴플리트',
        'price': 400000,
        'isFree': false,
        'description': '헤어 스타일링 기기입니다. 풀세트.',
        'category': ProductCategoryType.beauty,
        'status': ProductStatusType.sale,
      },
      {
        'title': '원목 책상 + 의자 세트',
        'price': 200000,
        'isFree': false,
        'description': '인테리어용 원목 책상 세트입니다.',
        'category': ProductCategoryType.furniture,
        'status': ProductStatusType.sale,
      },
      {
        'title': '고양이 캐타워 대형',
        'price': 30000,
        'isFree': false,
        'description': '고양이가 좋아하는 캐타워입니다.',
        'category': ProductCategoryType.petSupplies,
        'status': ProductStatusType.soldOut,
      },
      {
        'title': '무료 나눔) 화분 3개 세트',
        'price': 0,
        'isFree': true,
        'description': '이사 가서 나눔합니다. 직거래만.',
        'category': ProductCategoryType.plant,
        'status': ProductStatusType.sale,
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
        imageUrls: [sampleImages[i]],
        status: data['status'] as ProductStatusType,
        createdAt: DateTime.now().subtract(Duration(hours: i * 3)),
        updatedAt: DateTime.now().subtract(Duration(hours: i * 3)),
        viewCount: (10 - i) * 5,
        owner: UserModel(
          uid: 'user_$i',
          nickname: '판매자${i + 1}',
          profileUrl: null,
        ),
        likers: [],
      ));
    }
  }

  /// 상품 목록 조회 (페이징 + 검색 지원)
  Future<ProductSearchResult> getProducts(ProductSearchOption option) async {
    // 네트워크 지연 시뮬레이션
    await Future.delayed(const Duration(milliseconds: 300));

    const pageSize = 10;
    final startIndex = option.lastIndex ?? 0;
    
    // 필터링
    var filteredProducts = _mockProducts.where((product) {
      // 상태 필터
      if (option.status != null && option.status!.isNotEmpty) {
        if (!option.status!.contains(product.status)) {
          return false;
        }
      }
      
      // 🔥 키워드 검색 (제목, 설명에서 검색)
      if (option.keyword != null && option.keyword!.trim().isNotEmpty) {
        final keyword = option.keyword!.toLowerCase();
        final title = (product.title ?? '').toLowerCase();
        final description = (product.description ?? '').toLowerCase();
        if (!title.contains(keyword) && !description.contains(keyword)) {
          return false;
        }
      }
      
      // 🔥 카테고리 필터
      if (option.category != null && option.category != ProductCategoryType.none) {
        if (product.categoryType != option.category) {
          return false;
        }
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
