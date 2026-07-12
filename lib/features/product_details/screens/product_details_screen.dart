import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import 'package:shopwave/common/widgets/custom_button.dart';
import 'package:shopwave/common/widgets/search_app_bar.dart';
import 'package:shopwave/common/widgets/stars.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/product_details/services/product_details_services.dart';
import 'package:shopwave/features/search/screens/search_screen.dart';
import 'package:shopwave/models/product.dart';
import 'package:shopwave/providers/user_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  static const String routeName = '/product-details';
  final Product product;
  const ProductDetailScreen({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final ProductDetailsServices productDetailsServices =
      ProductDetailsServices();
  double avgRating = 0;
  double myRating = 0;

  @override
  void initState() {
    super.initState();
    double totalRating = 0;
    for (int i = 0; i < widget.product.rating!.length; i++) {
      totalRating += widget.product.rating![i].rating;
      if (widget.product.rating![i].userId ==
          Provider.of<UserProvider>(context, listen: false).user.id) {
        myRating = widget.product.rating![i].rating;
      }
    }

    if (totalRating != 0) {
      avgRating = totalRating / widget.product.rating!.length;
    }
  }

  void navigateToSearchScreen(String query) {
    Navigator.pushNamed(context, SearchScreen.routeName, arguments: query);
  }

  void addToCart() {
    productDetailsServices.addToCart(
      context: context,
      product: widget.product,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      appBar: const SearchAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: GlobalVariables.spaceL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: GlobalVariables.surfaceColor,
              padding: const EdgeInsets.symmetric(
                  vertical: GlobalVariables.spaceM),
              child: CarouselSlider(
                items: widget.product.images.map(
                  (i) {
                    return Builder(
                      builder: (BuildContext context) => Image.network(
                        i,
                        fit: BoxFit.contain,
                        height: 280,
                        errorBuilder: (context, error, stackTrace) =>
                            const SizedBox(
                          height: 280,
                          child: Icon(
                            Icons.image_outlined,
                            size: 60,
                            color: GlobalVariables.textSecondary,
                          ),
                        ),
                      ),
                    );
                  },
                ).toList(),
                options: CarouselOptions(
                  viewportFraction: 1,
                  height: 300,
                ),
              ),
            ),
            const SizedBox(height: GlobalVariables.spaceM),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: GlobalVariables.spaceM),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Stars(rating: avgRating),
                      const SizedBox(width: GlobalVariables.spaceS),
                      Text(
                        avgRating > 0
                            ? avgRating.toStringAsFixed(1)
                            : 'No ratings yet',
                        style: const TextStyle(
                          fontSize: 13,
                          color: GlobalVariables.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: GlobalVariables.spaceS),
                  Text(
                    widget.product.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: GlobalVariables.textPrimary,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: GlobalVariables.spaceS),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${widget.product.price}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: GlobalVariables.textPrimary,
                        ),
                      ),
                      const SizedBox(width: GlobalVariables.spaceS),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: GlobalVariables.successColor
                              .withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(
                              GlobalVariables.radiusPill),
                        ),
                        child: const Text(
                          'In stock',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: GlobalVariables.successColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: GlobalVariables.spaceL),
                  const Text(
                    'About this item',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: GlobalVariables.textPrimary,
                    ),
                  ),
                  const SizedBox(height: GlobalVariables.spaceS),
                  Text(
                    widget.product.description,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: GlobalVariables.textSecondary,
                    ),
                  ),
                  const SizedBox(height: GlobalVariables.spaceL),
                  CustomButton(
                    text: 'Buy Now',
                    onTap: () {},
                  ),
                  const SizedBox(height: GlobalVariables.spaceM),
                  OutlinedButton.icon(
                    onPressed: addToCart,
                    icon: const Icon(Icons.add_shopping_cart_outlined),
                    label: const Text('Add to Cart'),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                  ),
                  const SizedBox(height: GlobalVariables.spaceL),
                  const Divider(),
                  const SizedBox(height: GlobalVariables.spaceS),
                  const Text(
                    'Rate the product',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: GlobalVariables.textPrimary,
                    ),
                  ),
                  const SizedBox(height: GlobalVariables.spaceS),
                  Center(
                    child: RatingBar.builder(
                      initialRating: myRating,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemPadding: const EdgeInsets.symmetric(horizontal: 4),
                      itemBuilder: (context, _) => const Icon(
                        Icons.star_rounded,
                        color: GlobalVariables.secondaryColor,
                      ),
                      onRatingUpdate: (rating) {
                        productDetailsServices.rateProduct(
                          context: context,
                          product: widget.product,
                          rating: rating,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}