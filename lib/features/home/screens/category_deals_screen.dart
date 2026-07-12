import 'package:flutter/material.dart';

import 'package:shopwave/common/widgets/empty_state.dart';

import 'package:shopwave/constants/global_variables.dart';

import 'package:shopwave/features/home/services/home_services.dart';
import 'package:shopwave/features/product_details/screens/product_details_screen.dart';

import 'package:shopwave/models/product.dart';

class CategoryDealsScreen extends StatefulWidget {
  static const String routeName = '/category-deals';

  final String category;

  const CategoryDealsScreen({
    super.key,
    required this.category,
  });

  @override
  State<CategoryDealsScreen> createState() => _CategoryDealsScreenState();
}

class _CategoryDealsScreenState extends State<CategoryDealsScreen> {
  List<Product>? productList;

  final HomeServices homeServices = HomeServices();

  @override
  void initState() {
    super.initState();

    fetchCategoryProducts();
  }

  Future<void> fetchCategoryProducts() async {
    productList = await homeServices.fetchCategoryProducts(
      context: context,
      category: widget.category,
    );

    if (mounted) {
      setState(() {});
    }
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(
        color: GlobalVariables.secondaryColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: GlobalVariables.scaffoldColor,
        title: Text(
          widget.category,
          style: const TextStyle(
            color: GlobalVariables.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: productList == null
          ? _buildLoading()
          : productList!.isEmpty
              ? EmptyState(
                  icon: Icons.category_outlined,
                  title: 'Nothing here yet',
                  message: 'No products found in ${widget.category}.',
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(
                    GlobalVariables.spaceM,
                  ),
                  itemCount: productList!.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: GlobalVariables.spaceM,
                    mainAxisSpacing: GlobalVariables.spaceM,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final product = productList![index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          ProductDetailScreen.routeName,
                          arguments: product,
                        );
                      },
                      child: _CategoryProductCard(
                        product: product,
                      ),
                    );
                  },
                ),
    );
  }
}

// =====================================
// CATEGORY PRODUCT CARD
// =====================================
class _CategoryProductCard extends StatelessWidget {
  final Product product;

  const _CategoryProductCard({
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: GlobalVariables.surfaceColor,
        borderRadius: BorderRadius.circular(
          GlobalVariables.radiusM,
        ),
        boxShadow: GlobalVariables.softShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SizedBox(
              width: double.infinity,
              child: product.images.isNotEmpty
                  ? Image.network(
                      product.images[0],
                      fit: BoxFit.cover,
                    )
                  : Container(
                      color: GlobalVariables.fieldFillColor,
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: GlobalVariables.textSecondary,
                      ),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(
              GlobalVariables.spaceS,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: GlobalVariables.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${product.price}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: GlobalVariables.secondaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}