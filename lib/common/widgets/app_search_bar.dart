import 'package:flutter/material.dart';
import 'package:shopwave/constants/global_variables.dart';
 
/// Consistent search field used in the home / cart / product app bars.
class AppSearchBar extends StatelessWidget {
  final ValueChanged<String> onSubmitted;
  final String hintText;
  final bool autofocus;
  final TextEditingController? controller;
 
  const AppSearchBar({
    super.key,
    required this.onSubmitted,
    this.hintText = 'Search products',
    this.autofocus = false,
    this.controller,
  });
 
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      textInputAction: TextInputAction.search,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        prefixIcon: const Icon(Icons.search, size: 22),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        fillColor: GlobalVariables.fieldFillColor,
      ),
    );
  }
}