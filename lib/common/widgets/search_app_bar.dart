import 'package:flutter/material.dart';
import 'package:shopwave/common/widgets/app_search_bar.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/search/screens/search_screen.dart';
 
/// Shared app bar with an embedded search field, used across the
/// Cart, Product Details and Search screens for a consistent look.
class SearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String hintText;
 
  const SearchAppBar({super.key, this.hintText = 'Search products'});
 
  void _navigateToSearch(BuildContext context, String query) {
    if (query.trim().isEmpty) return;
    Navigator.pushNamed(context, SearchScreen.routeName, arguments: query);
  }
 
  @override
  Size get preferredSize => const Size.fromHeight(64);
 
  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.only(right: GlobalVariables.spaceM),
        child: AppSearchBar(
          hintText: hintText,
          onSubmitted: (q) => _navigateToSearch(context, q),
        ),
      ),
    );
  }
}