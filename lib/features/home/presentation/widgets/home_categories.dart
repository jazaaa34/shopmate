
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../products/presentation/bloc/product_bloc.dart';
import '../../../products/presentation/bloc/product_event.dart';

class HomeCategories extends StatefulWidget {
  const HomeCategories({super.key});

  @override
  State<HomeCategories> createState() => _HomeCategoriesState();
}

class _HomeCategoriesState extends State<HomeCategories> {
  int selectedIndex = 0;

  final Color primaryColor = const Color(0xFF252957);

  final List<Map<String, dynamic>> categories = [
    {'name': 'All', 'category': '', 'icon': Icons.grid_view_rounded},
    {
      'name': 'Beauty',
      'category': 'beauty',
      'icon': Icons.face_retouching_natural,
    },
    {
      'name': 'Fashion',
      'category': 'mens-shirts',
      'icon': Icons.checkroom_rounded,
    },
    {
      'name': 'Furniture',
      'category': 'furniture',
      'icon': Icons.chair_rounded,
    },
    {
      'name': 'Electronics',
      'category': 'smartphones',
      'icon': Icons.devices_rounded,
    },
  ];

  void selectCategory(int index) {
    setState(() {
      selectedIndex = index;
    });

    final category = categories[index]['category'] as String;

    if (category.isEmpty) {
      context.read<ProductBloc>().add(FetchProductsEvent());
    } else {
      context.read<ProductBloc>().add(
        FetchProductsByCategoryEvent(category),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 105,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];

          return GestureDetector(
            onTap: () => selectCategory(index),
            child: Padding(
              padding: const EdgeInsets.only(right: 18),
              child: Column(
                children: [
                  Container(
                    height: 62,
                    width: 62,
                    decoration: BoxDecoration(
                      color: selectedIndex == index
                          ? primaryColor
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      category['icon'] as IconData,
                      color: selectedIndex == index
                          ? Colors.white
                          : primaryColor,
                      size: 27,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    category['name'] as String,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
