import 'package:flutter/material.dart';
import 'package:shopwave/common/widgets/empty_state.dart';
import 'package:shopwave/common/widgets/search_app_bar.dart';
import 'package:shopwave/common/widgets/skeleton.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/product_details/screens/product_details_screen.dart';
import 'package:shopwave/features/search/services/search_services.dart';
import 'package:shopwave/features/search/widget/searched_product.dart';
import 'package:shopwave/models/product.dart';

class SearchScreen extends StatefulWidget {
  static const String routeName = '/search-screen';
  final String searchQuery;
  const SearchScreen({
    Key? key,
    required this.searchQuery,
  }) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<Product>? products;
  final SearchServices searchServices = SearchServices();

  @override
  void initState() {
    super.initState();
    fetchSearchedProduct();
  }

  Future<void> fetchSearchedProduct() async {
    products = await searchServices.fetchSearchedProduct(
      context: context,
      searchQuery: widget.searchQuery,
    );
    if (mounted) setState(() {});
  }

  void navigateToSearchScreen(String query) {
    Navigator.pushNamed(context, SearchScreen.routeName, arguments: query);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      appBar: const SearchAppBar(),
      body: products == null
          ? _buildLoading()
          : products!.isEmpty
              ? EmptyState(
                  icon: Icons.search_off_rounded,
                  title: 'No results found',
                  message:
                      'We couldn\'t find anything for "${widget.searchQuery}". Try a different keyword.',
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        GlobalVariables.spaceM,
                        GlobalVariables.spaceM,
                        GlobalVariables.spaceM,
                        GlobalVariables.spaceS,
                      ),
                      child: Text(
                        '${products!.length} results for "${widget.searchQuery}"',
                        style: const TextStyle(
                          fontSize: 13,
                          color: GlobalVariables.textSecondary,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(
                          GlobalVariables.spaceM,
                          GlobalVariables.spaceS,
                          GlobalVariables.spaceM,
                          GlobalVariables.spaceL,
                        ),
                        itemCount: products!.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(height: GlobalVariables.spaceM),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                ProductDetailScreen.routeName,
                                arguments: products![index],
                              );
                            },
                            child: SearchedProduct(
                              product: products![index],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
    );
  }

  Widget _buildLoading() {
    return ListView.separated(
      padding: const EdgeInsets.all(GlobalVariables.spaceM),
      itemCount: 6,
      separatorBuilder: (_, __) =>
          const SizedBox(height: GlobalVariables.spaceM),
      itemBuilder: (_, __) => const Row(
        children: [
          Skeleton(width: 96, height: 96, radius: GlobalVariables.radiusM),
          SizedBox(width: GlobalVariables.spaceM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Skeleton(height: 14),
                SizedBox(height: GlobalVariables.spaceS),
                Skeleton(width: 140, height: 14),
                SizedBox(height: GlobalVariables.spaceS),
                Skeleton(width: 80, height: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}