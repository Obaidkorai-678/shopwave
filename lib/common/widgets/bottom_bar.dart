import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:badges/badges.dart' as badges;

import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/account/screens/account_screen.dart';
import 'package:shopwave/features/cart/screens/cart_screen.dart';
import 'package:shopwave/features/home/screens/home_screen.dart';
import 'package:shopwave/providers/user_provider.dart';

class BottomBar extends StatefulWidget {
  static const String routeName = '/actual-home';

  const BottomBar({Key? key}) : super(key: key);

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _page = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    AccountScreen(),
    CartScreen(),
  ];

  void updatePage(int page) {
    setState(() {
      _page = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    final int cartCount = context.watch<UserProvider>().user.cart.length;

    return Scaffold(
      body: IndexedStack(index: _page, children: pages),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          color: GlobalVariables.surfaceColor,
          border: Border(top: BorderSide(color: GlobalVariables.borderColor)),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: GlobalVariables.surfaceColor,
            indicatorColor: GlobalVariables.secondaryColor.withValues(alpha: 0.14),
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
              (states) => TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: states.contains(WidgetState.selected)
                    ? GlobalVariables.primaryColorDark
                    : GlobalVariables.textSecondary,
              ),
            ),
          ),
          child: NavigationBar(
            selectedIndex: _page,
            onDestinationSelected: updatePage,
            height: 66,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(
                  Icons.home_rounded,
                  color: GlobalVariables.primaryColorDark,
                ),
                label: 'Home',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(
                  Icons.person_rounded,
                  color: GlobalVariables.primaryColorDark,
                ),
                label: 'Account',
              ),
              NavigationDestination(
                icon: _CartIcon(count: cartCount, filled: false),
                selectedIcon: _CartIcon(count: cartCount, filled: true),
                label: 'Cart',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartIcon extends StatelessWidget {
  final int count;
  final bool filled;

  const _CartIcon({Key? key, required this.count, required this.filled})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      filled ? Icons.shopping_cart_rounded : Icons.shopping_cart_outlined,
      color: filled ? GlobalVariables.primaryColorDark : null,
    );

    if (count == 0) {
      return icon;
    }

    return badges.Badge(
  badgeContent: Text(
    '$count',
    style: const TextStyle(
      color: Colors.white,
      fontSize: 11,
    ),
  ),
  badgeColor: Colors.red,
  elevation: 0,
  toAnimate: false,
  child: icon,
);
  }
}
