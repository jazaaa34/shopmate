import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../../wishlist/presentation/bloc/wishlist_bloc.dart';
import '../../../wishlist/presentation/bloc/wishlist_event.dart';
import '../../../wishlist/presentation/bloc/wishlist_state.dart';

class ProductFavoriteButton extends StatelessWidget {
  final Product product;
  final double iconSize;

  const ProductFavoriteButton({
    super.key,
    required this.product,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WishlistBloc, WishlistState>(
      builder: (context, state) {
        final isFavorite = state.products.any(
              (item) => item.id == product.id,
        );

        return IconButton(
          onPressed: () {
            if (isFavorite) {
              context.read<WishlistBloc>().add(
                RemoveWishlistProductEvent(product.id),
              );
            } else {
              context.read<WishlistBloc>().add(
                AddWishlistProductEvent(product),
              );
            }
          },
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : Colors.grey,
            size: iconSize,
          ),
        );
      },
    );
  }
}