import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/cart/services/cart_services.dart';
import 'package:shopwave/features/product_details/services/product_details_services.dart';
import 'package:shopwave/models/product.dart';
import 'package:shopwave/providers/user_provider.dart';

class CartProduct extends StatefulWidget {
  final int index;
  const CartProduct({
    Key? key,
    required this.index,
  }) : super(key: key);

  @override
  State<CartProduct> createState() => _CartProductState();
}

class _CartProductState extends State<CartProduct> {
  final ProductDetailsServices productDetailsServices =
      ProductDetailsServices();
  final CartServices cartServices = CartServices();

  void increaseQuantity(Product product) {
    productDetailsServices.addToCart(
      context: context,
      product: product,
    );
  }

  void decreaseQuantity(Product product) {
    cartServices.removeFromCart(
      context: context,
      product: product,
    );
  }

  @override
  Widget build(BuildContext context) {
    final productCart = context.watch<UserProvider>().user.cart[widget.index];
    final product = Product.fromMap(productCart['product']);
    final quantity = productCart['quantity'];

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: GlobalVariables.spaceM,
        vertical: GlobalVariables.spaceS,
      ),
      padding: const EdgeInsets.all(GlobalVariables.spaceM),
      decoration: BoxDecoration(
        color: GlobalVariables.surfaceColor,
        borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
        border: Border.all(color: GlobalVariables.borderColor),
        boxShadow: GlobalVariables.subtleShadow,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
            child: Container(
              width: 92,
              height: 92,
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
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: GlobalVariables.textPrimary,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: GlobalVariables.spaceXS),
                Text(
                  '\$${product.price}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: GlobalVariables.textPrimary,
                  ),
                ),
                const SizedBox(height: GlobalVariables.spaceS),
                Row(
                  children: [
                    _QtyButton(
                      icon: Icons.remove,
                      onTap: () => decreaseQuantity(product),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: GlobalVariables.spaceM,
                      ),
                      child: Text(
                        quantity.toString(),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: GlobalVariables.textPrimary,
                        ),
                      ),
                    ),
                    _QtyButton(
                      icon: Icons.add,
                      onTap: () => increaseQuantity(product),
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

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: GlobalVariables.fieldFillColor,
          borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
          border: Border.all(color: GlobalVariables.borderColor),
        ),
        child: Icon(icon, size: 18, color: GlobalVariables.textPrimary),
      ),
    );
  }
}