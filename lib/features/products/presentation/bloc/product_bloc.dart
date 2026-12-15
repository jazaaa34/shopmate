
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/search_products.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/usecases/get_products_by_category.dart';

import 'product_event.dart';
import 'product_state.dart';


class ProductBloc extends Bloc<ProductEvent, ProductState> {

  final GetProducts getProducts;
  final SearchProducts searchProducts;
  final GetCategories getCategories;
  final GetProductsByCategory getProductsByCategory;

  final int limit = 10;

  int skip = 0;
  bool hasMore = true;
  bool isFiltered = false;

  List<Product> allProducts = [];
  List<String> categories = [];

  ProductBloc({
    required this.getProducts,
    required this.searchProducts,
    required this.getCategories,
    required this.getProductsByCategory,
  }) : super(ProductInitial()) {

    on<FetchProductsEvent>(_onFetchProducts);
    on<LoadMoreProductsEvent>(_onLoadMoreProducts);
    on<SearchProductsEvent>(_onSearchProducts);
    on<FetchCategoriesEvent>(_onFetchCategories);
    on<FetchProductsByCategoryEvent>(_onFetchProductsByCategory);
  }


  Future<void> _onFetchProducts(
      FetchProductsEvent event,
      Emitter<ProductState> emit,
      ) async {

    skip = 0;
    hasMore = true;
    isFiltered = false;
    allProducts = [];

    emit(ProductLoading());

    try {
      final products = await getProducts(
        limit: limit,
        skip: skip,
      );

      allProducts = products;
      skip += products.length;

      if (products.length < limit) {
        hasMore = false;
      }

      emit(ProductLoaded(
        allProducts,
        categories: categories,
      ));

    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }


  Future<void> _onLoadMoreProducts(
      LoadMoreProductsEvent event,
      Emitter<ProductState> emit,
      ) async {

    if (!hasMore || isFiltered) return;
    if (state is! ProductLoaded) return;

    emit(ProductLoaded(
      allProducts,
      categories: categories,
      isLoadingMore: true,
    ));

    try {

      final products = await getProducts(
        limit: limit,
        skip: skip,
      );


      allProducts.addAll(products);
      skip += products.length;

      if (products.length < limit) {
        hasMore = false;
      }

      emit(ProductLoaded(
        allProducts,
        categories: categories,
      ));

    } catch (e) {

      emit(ProductLoaded(
        allProducts,
        categories: categories,
      ));
    }
  }


  Future<void> _onSearchProducts(
      SearchProductsEvent event,
      Emitter<ProductState> emit,
      ) async {

    isFiltered = true;
    hasMore = false;

    emit(ProductLoading());

    try {
      final products = await searchProducts(event.query);

      allProducts = products;

      emit(ProductLoaded(
        allProducts,
        categories: categories,
      ));

    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }


  Future<void> _onFetchCategories(
      FetchCategoriesEvent event,
      Emitter<ProductState> emit,
      ) async {

    try {
      categories = await getCategories();

      if (state is ProductLoaded) {
        emit(ProductLoaded(
          allProducts,
          categories: categories,
        ));
      } else {
        emit(CategoriesLoaded(categories));
      }

    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }


  Future<void> _onFetchProductsByCategory(
      FetchProductsByCategoryEvent event,
      Emitter<ProductState> emit,
      ) async {

    isFiltered = true;
    hasMore = false;

    emit(ProductLoading());

    try {
      final products = await getProductsByCategory(
        event.category,
      );

      allProducts = products;

      emit(ProductLoaded(
        allProducts,
        categories: categories,
      ));

    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
