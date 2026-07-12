import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopwave/common/widgets/custom_button.dart';
import 'package:shopwave/common/widgets/empty_state.dart';
import 'package:shopwave/common/widgets/search_app_bar.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/address/screens/address_screen.dart';
import 'package:shopwave/features/cart/widgets/cart_product.dart';
import 'package:shopwave/features/cart/widgets/cart_subtotal.dart';
import 'package:shopwave/features/home/widgets/address_box.dart';
import 'package:shopwave/features/search/screens/search_screen.dart';
import 'package:shopwave/providers/user_provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void navigateToSearchScreen(String query) {
    Navigator.pushNamed(context, SearchScreen.routeName, arguments: query);
  }

  void navigateToAddress(int sum) {
    Navigator.pushNamed(
      context,
      AddressScreen.routeName,
      arguments: sum.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    int sum = 0;
    user.cart
        .map((e) => sum += e['quantity'] * e['product']['price'] as int)
        .toList();

    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      appBar: const SearchAppBar(),
      body: user.cart.isEmpty
          ? const EmptyState(
              icon: Icons.shopping_cart_outlined,
              title: 'Your cart is empty',
              message: 'Browse products and add items to your cart.',
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: GlobalVariables.spaceL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AddressBox(),
                  const SizedBox(height: GlobalVariables.spaceL),
                  Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: GlobalVariables.spaceM,
                    ),
                    padding: const EdgeInsets.all(GlobalVariables.spaceM),
                    decoration: BoxDecoration(
                      color: GlobalVariables.surfaceColor,
                      borderRadius:
                          BorderRadius.circular(GlobalVariables.radiusM),
                      border: Border.all(color: GlobalVariables.borderColor),
                    ),
                    child: Column(
                      children: [
                        const CartSubtotal(),
                        const SizedBox(height: GlobalVariables.spaceM),
                        CustomButton(
                          text: 'Proceed to Buy (${user.cart.length} items)',
                          onTap: () => navigateToAddress(sum),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: GlobalVariables.spaceM),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: GlobalVariables.spaceM,
                      vertical: GlobalVariables.spaceS,
                    ),
                    child: Text(
                      'Items (${user.cart.length})',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: GlobalVariables.textPrimary,
                      ),
                    ),
                  ),
                  ListView.builder(
                    itemCount: user.cart.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return CartProduct(
                        index: index,
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}