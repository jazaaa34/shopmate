
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';

import '../widgets/product_grid.dart';
import '../widgets/product_category_list.dart';
import '../widgets/product_search_bar.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController =
  TextEditingController();

  String selectedCategory = 'All';

  @override
  void initState() {
    super.initState();

    context.read<ProductBloc>().add(FetchProductsEvent());
    context.read<ProductBloc>().add(FetchCategoriesEvent());

    _scrollController.addListener(() {
      if (!_scrollController.hasClients) return;

      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        context.read<ProductBloc>().add(LoadMoreProductsEvent());
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void searchProducts(String query) {
    setState(() {
      selectedCategory = 'All';
    });

    if (query.trim().isEmpty) {
      context.read<ProductBloc>().add(FetchProductsEvent());
    } else {
      context.read<ProductBloc>().add(
        SearchProductsEvent(query.trim()),
      );
    }
  }

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
      _searchController.clear();
    });

    if (category == 'All') {
      context.read<ProductBloc>().add(FetchProductsEvent());
    } else {
      context.read<ProductBloc>().add(
        FetchProductsByCategoryEvent(category),
      );
    }
  }

  String formatCategory(String category) {
    return category
        .replaceAll('-', ' ')
        .split(' ')
        .map((word) => word.isEmpty
        ? ''
        : '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ShopMate Products'),
        centerTitle: true,
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is ProductError) {
            return Center(
              child: Text(state.message),
            );
          }

          if (state is ProductLoaded) {
            return Column(
              children: [
                ProductSearchBar(
                  controller: _searchController,
                  onSearch: searchProducts,
                  onClear: () {
                    _searchController.clear();
                    searchProducts('');
                  },
                ),

                ProductCategoryList(
                  categories: state.categories,
                  selectedCategory: selectedCategory,
                  onCategorySelected: selectCategory,
                  formatCategory: formatCategory,
                ),

                const SizedBox(height: 8),

                Expanded(
                  child: ProductGrid(
                    products: state.products,
                    scrollController: _scrollController,
                    isLoadingMore: state.isLoadingMore,
                  ),
                ),
              ],
            );
          }

          return const Center(
            child: Text('Welcome to ShopMate'),
          );
        },
      ),
    );
  }
}
