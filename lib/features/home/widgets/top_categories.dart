import 'package:flutter/material.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/home/screens/category_deals_screen.dart';

class TopCategories extends StatelessWidget {
  const TopCategories({super.key});

  void navigateToCategoryPage(BuildContext context, String category) {
    Navigator.pushNamed(context, CategoryDealsScreen.routeName,
        arguments: category);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: GlobalVariables.spaceM,
        ),
        itemCount: GlobalVariables.categoryImages.length,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (_, __) =>
            const SizedBox(width: GlobalVariables.spaceM),
        itemBuilder: (context, index) {
          final category = GlobalVariables.categoryImages[index];
          return GestureDetector(
            onTap: () => navigateToCategoryPage(context, category['title']!),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 62,
                  width: 62,
                  decoration: BoxDecoration(
                    color: GlobalVariables.fieldFillColor,
                    borderRadius:
                        BorderRadius.circular(GlobalVariables.radiusM),
                    border: Border.all(color: GlobalVariables.borderColor),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    category['image']!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.category_outlined,
                      color: GlobalVariables.textSecondary,
                    ),
                  ),
                ),
                const SizedBox(height: GlobalVariables.spaceS),
                Text(
                  category['title']!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: GlobalVariables.textPrimary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}