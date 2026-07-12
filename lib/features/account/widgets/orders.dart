import 'package:flutter/material.dart';
import 'package:shopwave/common/widgets/skeleton.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/account/services/account_services.dart';
import 'package:shopwave/features/account/widgets/single_product.dart';
import 'package:shopwave/features/order_details/screens/order_details.dart';
import 'package:shopwave/models/order.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  List<Order>? orders;
  final AccountServices accountServices = AccountServices();

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    orders = await accountServices.fetchMyOrders(context: context);

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    if (orders == null) {
      return _buildLoading();
    }

    if (orders!.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: GlobalVariables.spaceM),
        child: Text(
          'You have no orders yet.',
          style: TextStyle(
            color: GlobalVariables.textSecondary,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: GlobalVariables.spaceM,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Your Orders',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: GlobalVariables.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () {
                },

                child: const Text(
                  'See all',
                  style: TextStyle(
                    color: GlobalVariables.primaryColorDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: GlobalVariables.spaceM),
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: GlobalVariables.spaceM,
            ),
            itemCount: orders!.length,
            separatorBuilder: (_, __) =>
                const SizedBox(width: GlobalVariables.spaceM),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    OrderDetailScreen.routeName,
                    arguments: orders![index],
                  );
                },
                child: SingleProduct(
                  image: orders![index].products.first.images.first,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildLoading() {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: GlobalVariables.spaceM,
        ),
        itemCount: 4,
        separatorBuilder: (_, __) =>
            const SizedBox(width: GlobalVariables.spaceM),
        itemBuilder: (_, __) => const Skeleton(
          width: 150,
          height: 160,
          radius: GlobalVariables.radiusM,
        ),
      ),
    );
  }
}