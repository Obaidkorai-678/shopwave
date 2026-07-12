import 'package:flutter/material.dart';
import 'package:shopwave/common/widgets/stars.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/models/product.dart';

class SearchedProduct extends StatelessWidget {
  final Product product;
  const SearchedProduct({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double totalRating = 0;
    for (int i = 0; i < product.rating!.length; i++) {
      totalRating += product.rating![i].rating;
    }
    double avgRating = 0;
    if (totalRating != 0) {
      avgRating = totalRating / product.rating!.length;
    }

    return Container(
      decoration: BoxDecoration(
        color: GlobalVariables.surfaceColor,
        borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
        border: Border.all(color: GlobalVariables.borderColor),
        boxShadow: GlobalVariables.subtleShadow,
      ),
      padding: const EdgeInsets.all(GlobalVariables.spaceS + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
            child: Container(
              width: 104,
              height: 104,
              color: GlobalVariables.fieldFillColor,
              child: Image.network(
                product.images[0],
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.image_outlined,
                  color: GlobalVariables.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(width: GlobalVariables.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: GlobalVariables.textPrimary,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: GlobalVariables.spaceXS),
                Stars(rating: avgRating),
                const SizedBox(height: GlobalVariables.spaceS),
                Text(
                  '\$${product.price}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: GlobalVariables.textPrimary,
                  ),
                ),
                const SizedBox(height: GlobalVariables.spaceXS),
                const Row(
                  children: [
                    Icon(
                      Icons.local_shipping_outlined,
                      size: 14,
                      color: GlobalVariables.successColor,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Free shipping • In stock',
                      style: TextStyle(
                        fontSize: 12,
                        color: GlobalVariables.successColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}