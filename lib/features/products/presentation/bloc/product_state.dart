
import '../../domain/entities/product.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<Product> products;
  final List<String> categories;
  final bool isLoadingMore;

  ProductLoaded(
      this.products, {
        this.categories = const [],
        this.isLoadingMore = false,
      });
}


class CategoriesLoaded extends ProductState {
  final List<String> categories;

  CategoriesLoaded(this.categories);
}

class ProductError extends ProductState {
  final String message;

  ProductError(this.message);
}
