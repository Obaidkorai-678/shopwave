import 'package:flutter/material.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/account/services/account_services.dart';
import 'package:shopwave/features/account/widgets/account_button.dart';

class TopButtons extends StatelessWidget {
  const TopButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: GlobalVariables.spaceS,
      ),
      child: Column(
        children: [
          Row(
            children: [
              AccountButton(
                text: 'Your Orders',
                icon: Icons.receipt_long_outlined,
                onTap: () {},
              ),
              AccountButton(
                text: 'Turn Seller',
                icon: Icons.storefront_outlined,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(
            height: GlobalVariables.spaceM,
          ),
          Row(
            children: [
              AccountButton(
                text: 'Log Out',
                icon: Icons.logout_rounded,
                onTap: () => AccountServices().logOut(context),
              ),
              AccountButton(
                text: 'Your Wish List',
                icon: Icons.favorite_border_rounded,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}