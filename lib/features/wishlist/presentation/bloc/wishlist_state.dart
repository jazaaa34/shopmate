
import '../../../products/domain/entities/product.dart';

class WishlistState {
  final List<Product> products;
  final bool isLoading;
  final String? error;

  const WishlistState({
    this.products = const [],
    this.isLoading = false,
    this.error,
  });

  WishlistState copyWith({
    List<Product>? products,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return WishlistState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : error ?? this.error,
    );
  }
}
