import 'package:bamtol_market_app/common/enum/market_enum.dart';
import 'package:equatable/equatable.dart';

class ProductSearchOption extends Equatable {
  // Firebase 의존성 제거 - 목업용 int로 변경
  int? lastIndex;
  List<ProductStatusType>? status;
  String? ownerId;
  // 🔥 검색 기능 추가
  String? keyword;
  ProductCategoryType? category;

  ProductSearchOption({
    this.lastIndex,
    this.status,
    this.ownerId,
    this.keyword,
    this.category,
  });

  ProductSearchOption copyWith({
    int? lastIndex,
    String? ownerId,
    List<ProductStatusType>? status,
    String? keyword,
    ProductCategoryType? category,
    bool clearLastIndex = false,
    bool clearKeyword = false,
    bool clearCategory = false,
  }) {
    return ProductSearchOption(
      lastIndex: clearLastIndex ? null : (lastIndex ?? this.lastIndex),
      status: status ?? this.status,
      ownerId: ownerId ?? this.ownerId,
      keyword: clearKeyword ? null : (keyword ?? this.keyword),
      category: clearCategory ? null : (category ?? this.category),
    );
  }

  @override
  List<Object?> get props => [
        lastIndex,
        status,
        ownerId,
        keyword,
        category,
      ];
}