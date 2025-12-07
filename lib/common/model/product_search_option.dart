import 'package:bamtol_market_app/common/enum/market_enum.dart';
import 'package:equatable/equatable.dart';

class ProductSearchOption extends Equatable {
  // Firebase 의존성 제거 - 목업용 int로 변경
  int? lastIndex;
  List<ProductStatusType>? status;
  String? ownerId;

  ProductSearchOption({
    this.lastIndex,
    this.status,
    this.ownerId,
  });

  ProductSearchOption copyWith({
    int? lastIndex,
    String? ownerId,
    List<ProductStatusType>? status,
    bool clearLastIndex = false,
  }) {
    return ProductSearchOption(
      lastIndex: clearLastIndex ? null : (lastIndex ?? this.lastIndex),
      status: status ?? this.status,
      ownerId: ownerId ?? this.ownerId,
    );
  }

  @override
  List<Object?> get props => [
        lastIndex,
        status,
        ownerId,
      ];
}