import 'package:shopwave/constants/utils.dart';
import 'package:shopwave/features/address/services/address_services.dart';
import 'package:flutter/material.dart';
import 'package:pay/pay.dart';
import 'package:provider/provider.dart';
import 'package:shopwave/common/widgets/custom_textfield.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/providers/user_provider.dart';
 
class AddressScreen extends StatefulWidget {
  static const String routeName = '/address';
  final String totalAmount;
  const AddressScreen({Key? key, required this.totalAmount}) : super(key: key);
 
  @override
  State<AddressScreen> createState() => _AddressScreenState();
}
 
class _AddressScreenState extends State<AddressScreen> {
  final TextEditingController flatBuildingController = TextEditingController();
  final TextEditingController areaController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final _addressFormKey = GlobalKey<FormState>();
 
  String addressToBeUsed = "";
  List<PaymentItem> paymentItems = [];
  late Future<PaymentConfiguration> applePayConfigFuture;
  late Future<PaymentConfiguration> googlePayConfigFuture;
  final AddressServices addressServices = AddressServices();
 
  @override
  void initState() {
    super.initState();
    paymentItems.add(
      PaymentItem(
        amount: widget.totalAmount,
        label: 'Total Amount',
        status: PaymentItemStatus.final_price,
      ),
    );
    applePayConfigFuture = PaymentConfiguration.fromAsset('applepay.json');
    googlePayConfigFuture = PaymentConfiguration.fromAsset('gpay.json');
  }
 
  @override
  void dispose() {
    super.dispose();
    flatBuildingController.dispose();
    areaController.dispose();
    pincodeController.dispose();
    cityController.dispose();
  }
 
  void onApplePayResult(res) {
    if (Provider.of<UserProvider>(
      context,
      listen: false,
    ).user.address.isEmpty) {
      addressServices.saveUserAddress(
        context: context,
        address: addressToBeUsed,
      );
    }
    addressServices.placeOrder(
      context: context,
      address: addressToBeUsed,
      totalSum: double.parse(widget.totalAmount),
    );
  }
 
  void onGooglePayResult(res) {
    if (Provider.of<UserProvider>(
      context,
      listen: false,
    ).user.address.isEmpty) {
      addressServices.saveUserAddress(
        context: context,
        address: addressToBeUsed,
      );
    }
    addressServices.placeOrder(
      context: context,
      address: addressToBeUsed,
      totalSum: double.parse(widget.totalAmount),
    );
  }
 
  void payPressed(String addressFromProvider) {
    addressToBeUsed = "";
 
    bool isForm =
        flatBuildingController.text.isNotEmpty ||
        areaController.text.isNotEmpty ||
        pincodeController.text.isNotEmpty ||
        cityController.text.isNotEmpty;
 
    if (isForm) {
      if (_addressFormKey.currentState!.validate()) {
        addressToBeUsed =
            '${flatBuildingController.text}, ${areaController.text}, ${cityController.text} - ${pincodeController.text}';
      } else {
        throw Exception('Please enter all the values!');
      }
    } else if (addressFromProvider.isNotEmpty) {
      addressToBeUsed = addressFromProvider;
    } else {
      showSnackBar(context, 'ERROR');
    }
  }
 @override
Widget build(BuildContext context) {
  final address = context.watch<UserProvider>().user.address;

  return Scaffold(
    backgroundColor: GlobalVariables.scaffoldColor,
    appBar: AppBar(
      elevation: 0,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: GlobalVariables.appBarGradient,
        ),
      ),
      title: const Text(
        'Delivery & Payment',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: GlobalVariables.textPrimary,
        ),
      ),
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(GlobalVariables.spaceM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (address.isNotEmpty) ...[
            const Text(
              'Saved Address',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: GlobalVariables.spaceS),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(GlobalVariables.spaceM),
              decoration: BoxDecoration(
                color: GlobalVariables.surfaceColor,
                borderRadius:
                    BorderRadius.circular(GlobalVariables.radiusM),
                border: Border.all(
                  color: GlobalVariables.borderColor,
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    color: GlobalVariables.primaryColorDark,
                  ),
                  const SizedBox(width: GlobalVariables.spaceS),
                  Expanded(
                    child: Text(
                      address,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: GlobalVariables.spaceL),
            const Row(
              children: [
                Expanded(child: Divider()),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: GlobalVariables.spaceM,
                  ),
                  child: Text("OR"),
                ),
                Expanded(child: Divider()),
              ],
            ),
            const SizedBox(height: GlobalVariables.spaceL),
          ],

          Form(
            key: _addressFormKey,
            child: Column(
              children: [
                CustomTextField(
                  controller: flatBuildingController,
                  hintText: 'Flat, House No, Building',
                ),
                const SizedBox(height: GlobalVariables.spaceM),
                CustomTextField(
                  controller: areaController,
                  hintText: 'Area, Street',
                ),
                const SizedBox(height: GlobalVariables.spaceM),
                CustomTextField(
                  controller: pincodeController,
                  hintText: 'Pincode',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: GlobalVariables.spaceM),
                CustomTextField(
                  controller: cityController,
                  hintText: 'Town / City',
                ),
              ],
            ),
          ),

          const SizedBox(height: GlobalVariables.spaceL),

          FutureBuilder<PaymentConfiguration>(
            future: applePayConfigFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const SizedBox();
              }

              return ApplePayButton(
                paymentConfiguration: snapshot.data!,
                paymentItems: paymentItems,
                onPaymentResult: onApplePayResult,
                onPressed: () => payPressed(address),
              );
            },
          ),

          const SizedBox(height: GlobalVariables.spaceM),

          FutureBuilder<PaymentConfiguration>(
            future: googlePayConfigFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const SizedBox();
              }

              return GooglePayButton(
                paymentConfiguration: snapshot.data!,
                paymentItems: paymentItems,
                onPaymentResult: onGooglePayResult,
                onPressed: () => payPressed(address),
              );
            },
          ),
        ],
      ),
    ),
    );
}

}