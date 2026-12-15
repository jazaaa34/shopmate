
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/presentation/bloc/product_bloc.dart';
import '../../../products/presentation/bloc/product_event.dart';
import '../../../products/presentation/bloc/product_state.dart';

import '../widgets/home_header.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/home_offer_banner.dart';
import '../widgets/home_section_title.dart';
import '../widgets/home_categories.dart';
import '../widgets/trending_products_section.dart';
import '../widgets/home_product_card.dart';

class HomePage extends StatelessWidget {
  final VoidCallback onViewAll;

  const HomePage({
    super.key,
    required this.onViewAll,
  });

  final Color primaryColor = const Color(0xFF252957);

  Future<void> _refreshProducts(BuildContext context) async {
    final productBloc = context.read<ProductBloc>();

    productBloc.add(FetchProductsEvent());

    await productBloc.stream.firstWhere(
          (state) => state is ProductLoaded || state is ProductError,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => _refreshProducts(context),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                  child: const HomeHeader(),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: const HomeSearchBar(),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
                  child: HomeOfferBanner(
                    onTap: onViewAll,
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 25, 20, 15),
                  child: HomeSectionTitle(
                    title: 'Categories',
                    subtitle: 'Explore by category',
                    onViewAll: onViewAll,
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: const HomeCategories(),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 30, 20, 15),
                  child: HomeSectionTitle(
                    title: 'Trending Products',
                    subtitle: 'Discover something you love',
                    onViewAll: onViewAll,
                  ),
                ),
              ),

              TrendingProductsSection(
                itemBuilder: (context, product) {
                  return HomeProductCard(product: product);
                },
              ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 30),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
