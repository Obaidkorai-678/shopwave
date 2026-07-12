import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/providers/user_provider.dart';

class CartSubtotal extends StatelessWidget {
  const CartSubtotal({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    int sum = 0;
    user.cart
        .map((e) => sum += e['quantity'] * e['product']['price'] as int)
        .toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GlobalVariables.spaceM),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Subtotal',
            style: TextStyle(
              fontSize: 16,
              color: GlobalVariables.textSecondary,
            ),
          ),
          Text(
            '\$$sum',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: GlobalVariables.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}