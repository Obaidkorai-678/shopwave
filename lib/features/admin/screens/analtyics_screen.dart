import 'package:flutter/material.dart';
import 'package:shopwave/common/widgets/loader.dart';
import 'package:shopwave/features/admin/models/sales.dart';
import 'package:shopwave/features/admin/services/admin_services.dart';
import 'package:shopwave/features/admin/widgets/category_products_chart.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  final AdminServices adminServices = AdminServices();

  int? totalSales;
  List<Sales>? earnings;

  @override
  void initState() {
    super.initState();
    getEarnings();
  }

  Future<void> getEarnings() async {
    final earningData = await adminServices.getEarnings(context);

    setState(() {
      totalSales = earningData['totalEarnings'];
      earnings = earningData['sales'];
    });
  }

  @override
  Widget build(BuildContext context) {
    if (earnings == null || totalSales == null) {
      return const Loader();
    }

    return Column(
      children: [
        Text(
          '\$$totalSales',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(
          height: 250,
          child: CategoryProductsChart(
            sales: earnings!,
          ),
        ),
      ],
    );
  }
}