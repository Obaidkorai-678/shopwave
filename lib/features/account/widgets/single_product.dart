import 'package:flutter/material.dart';
import 'package:shopwave/constants/global_variables.dart';

class SingleProduct extends StatelessWidget {
  final String image;

  const SingleProduct({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: const EdgeInsets.symmetric(
        horizontal: GlobalVariables.spaceS,
      ),
      decoration: BoxDecoration(
        color: GlobalVariables.surfaceColor,
        borderRadius: BorderRadius.circular(
          GlobalVariables.radiusM,
        ),
        border: Border.all(
          color: GlobalVariables.borderColor,
        ),
        boxShadow: GlobalVariables.subtleShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(
          GlobalVariables.spaceM,
        ),
        child: Image.network(
          image,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }
            return const Center(
              child: CircularProgressIndicator(),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Icon(
                Icons.image_outlined,
                color: GlobalVariables.textSecondary,
                size: 40,
              ),
            );
          },
        ),
      ),
    );
  }
}