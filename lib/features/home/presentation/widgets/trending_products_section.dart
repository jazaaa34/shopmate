
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/domain/entities/product.dart';
import '../../../products/presentation/bloc/product_bloc.dart';
import '../../../products/presentation/bloc/product_event.dart';
import '../../../products/presentation/bloc/product_state.dart';

class TrendingProductsSection extends StatelessWidget {
  final Widget Function(BuildContext, Product) itemBuilder;

  const TrendingProductsSection({
    super.key,
    required this.itemBuilder,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoaded) {
          final products = state.products;

          if (products.isEmpty) {
            return const SliverToBoxAdapter(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: Text('No products available'),
                ),
              ),
            );
          }
          return SliverLayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.crossAxisExtent;

              int columns;

              if (width < 600) {
                columns = 2;
              } else if (width < 900) {
                columns = 3;
              } else if (width < 1200) {
                columns = 4;
              } else {
                columns = 5;
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      if (index == products.length) {
                        if (state.isLoadingMore) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        return const SizedBox.shrink();
                      }

                      if (index >= products.length - 2 &&
                          !state.isLoadingMore) {
                        context.read<ProductBloc>().add(
                          LoadMoreProductsEvent(),
                        );
                      }

                      return itemBuilder(context, products[index]);
                    },
                    childCount: products.length + (state.isLoadingMore ? 1 : 0),
                  ),
                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount:columns,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.68,
                  ),
                ),
              );
            },
          );
        }

        return const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(35),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
        );
      },
    );
  }
}
