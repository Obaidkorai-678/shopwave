import 'package:shopwave/common/widgets/custom_button.dart';
import 'package:shopwave/common/widgets/search_app_bar.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/admin/services/admin_services.dart';
import 'package:shopwave/features/search/screens/search_screen.dart';
import 'package:shopwave/models/order.dart';
import 'package:shopwave/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class OrderDetailScreen extends StatefulWidget {
  static const String routeName = '/order-details';
  final Order order;
  const OrderDetailScreen({
    Key? key,
    required this.order,
  }) : super(key: key);

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  int currentStep = 0;
  final AdminServices adminServices = AdminServices();

  void navigateToSearchScreen(String query) {
    Navigator.pushNamed(context, SearchScreen.routeName, arguments: query);
  }

  @override
  void initState() {
    super.initState();
    currentStep = widget.order.status;
  }

  // !!! ONLY FOR ADMIN!!!
  void changeOrderStatus(int status) {
    adminServices.changeOrderStatus(
      context: context,
      status: status + 1,
      order: widget.order,
      onSuccess: () {
        setState(() {
          currentStep += 1;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context).user;

    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      appBar: const SearchAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(GlobalVariables.spaceM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Order details',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: GlobalVariables.textPrimary,
                ),
              ),
              const SizedBox(height: GlobalVariables.spaceM),
              _card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoRow(
                      'Order date',
                      DateFormat().format(
                        DateTime.fromMillisecondsSinceEpoch(
                            widget.order.orderedAt),
                      ),
                    ),
                    const SizedBox(height: GlobalVariables.spaceS),
                    _infoRow('Order ID', widget.order.id),
                    const SizedBox(height: GlobalVariables.spaceS),
                    _infoRow('Order total', '\$${widget.order.totalPrice}'),
                  ],
                ),
              ),
              const SizedBox(height: GlobalVariables.spaceL),
              const Text(
                'Purchase details',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: GlobalVariables.textPrimary,
                ),
              ),
              const SizedBox(height: GlobalVariables.spaceM),
              _card(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    for (int i = 0; i < widget.order.products.length; i++)
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: i == widget.order.products.length - 1
                              ? 0
                              : GlobalVariables.spaceM,
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(GlobalVariables.radiusS),
                              child: Container(
                                width: 84,
                                height: 84,
                                color: GlobalVariables.fieldFillColor,
                                child: Image.network(
                                  widget.order.products[i].images[0],
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(
                                    Icons.image_outlined,
                                    color: GlobalVariables.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: GlobalVariables.spaceM),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.order.products[i].name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: GlobalVariables.textPrimary,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Qty: ${widget.order.quantity[i]}',
                                    style: const TextStyle(
                                      color: GlobalVariables.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: GlobalVariables.spaceL),
              const Text(
                'Tracking',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: GlobalVariables.textPrimary,
                ),
              ),
              const SizedBox(height: GlobalVariables.spaceM),
              _card(
                padding: EdgeInsets.zero,
                child: Stepper(
                  currentStep: currentStep,
                  controlsBuilder: (context, details) {
                    if (user.type == 'admin') {
                      return Padding(
                        padding:
                            const EdgeInsets.only(top: GlobalVariables.spaceS),
                        child: CustomButton(
                          text: 'Done',
                          onTap: () => changeOrderStatus(details.currentStep),
                        ),
                      );
                    }
                    return const SizedBox();
                  },
                  steps: [
                    Step(
                      title: const Text('Pending'),
                      content: const Text(
                        'Your order is yet to be delivered',
                      ),
                      isActive: currentStep > 0,
                      state: currentStep > 0
                          ? StepState.complete
                          : StepState.indexed,
                    ),
                    Step(
                      title: const Text('Completed'),
                      content: const Text(
                        'Your order has been delivered, you are yet to sign.',
                      ),
                      isActive: currentStep > 1,
                      state: currentStep > 1
                          ? StepState.complete
                          : StepState.indexed,
                    ),
                    Step(
                      title: const Text('Received'),
                      content: const Text(
                        'Your order has been delivered and signed by you.',
                      ),
                      isActive: currentStep > 2,
                      state: currentStep > 2
                          ? StepState.complete
                          : StepState.indexed,
                    ),
                    Step(
                      title: const Text('Delivered'),
                      content: const Text(
                        'Your order has been delivered and signed by you!',
                      ),
                      isActive: currentStep >= 3,
                      state: currentStep >= 3
                          ? StepState.complete
                          : StepState.indexed,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card({required Widget child, EdgeInsets? padding}) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(GlobalVariables.spaceM),
      decoration: BoxDecoration(
        color: GlobalVariables.surfaceColor,
        borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
        border: Border.all(color: GlobalVariables.borderColor),
        boxShadow: GlobalVariables.subtleShadow,
      ),
      child: child,
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 96,
          child: Text(
            label,
            style: const TextStyle(color: GlobalVariables.textSecondary),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: GlobalVariables.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}