import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopwave/common/widgets/app_search_bar.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/home/widgets/carousel_image.dart';
import 'package:shopwave/features/home/widgets/deal_of_day.dart';
import 'package:shopwave/features/home/widgets/top_categories.dart';
import 'package:shopwave/features/search/screens/search_screen.dart';
import 'package:shopwave/providers/user_provider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void navigateToSearchScreen(String query) {
    if (query.trim().isEmpty) return;
    Navigator.pushNamed(context, SearchScreen.routeName, arguments: query);
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final String displayName =
        user.name.isNotEmpty ? user.name.split(' ').first : 'there';

    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      appBar: AppBar(
        titleSpacing: GlobalVariables.spaceM,
        toolbarHeight: 64,
        title: Row(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                gradient: GlobalVariables.brandGradient,
                borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
              ),
              child: const Icon(
                Icons.shopping_bag_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: GlobalVariables.spaceS + 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Hello, $displayName',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: GlobalVariables.textPrimary,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: GlobalVariables.textSecondary,
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          user.address.isNotEmpty
                              ? user.address
                              : 'Set your delivery address',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: GlobalVariables.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: const [
          _CircleIcon(icon: Icons.notifications_none_rounded),
          SizedBox(width: GlobalVariables.spaceM),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: GlobalVariables.spaceL),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              GlobalVariables.spaceM,
              GlobalVariables.spaceS,
              GlobalVariables.spaceM,
              GlobalVariables.spaceM,
            ),
            child: AppSearchBar(onSubmitted: navigateToSearchScreen),
          ),
          const CarouselImage(),
          const SizedBox(height: GlobalVariables.spaceL),
          const _SectionHeader(title: 'Shop by category'),
          const SizedBox(height: GlobalVariables.spaceM),
          const TopCategories(),
          const SizedBox(height: GlobalVariables.spaceL),
          const DealOfDay(),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GlobalVariables.spaceM),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: GlobalVariables.textPrimary,
        ),
      ),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  final IconData icon;
  const _CircleIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: GlobalVariables.fieldFillColor,
        borderRadius: BorderRadius.circular(GlobalVariables.radiusS),
      ),
      child: Icon(icon, size: 22, color: GlobalVariables.textPrimary),
    );
  }
}