import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:shopwave/common/widgets/custom_button.dart';
import 'package:shopwave/common/widgets/custom_textfield.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/constants/utils.dart';
import 'package:shopwave/features/admin/services/admin_services.dart';

class AddProductScreen extends StatefulWidget {
  static const String routeName = '/add-product';

  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final TextEditingController productNameController =
      TextEditingController();
  final TextEditingController descriptionController =
      TextEditingController();
  final TextEditingController priceController =
      TextEditingController();
  final TextEditingController quantityController =
      TextEditingController();

  final AdminServices adminServices = AdminServices();

  final _addProductFormKey = GlobalKey<FormState>();

  List<File> images = [];
  String category = 'Mobiles';

  final List<String> productCategories = [
    'Mobiles',
    'Essentials',
    'Appliances',
    'Books',
    'Fashion',
  ];

  @override
  void dispose() {
    productNameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    quantityController.dispose();
    super.dispose();
  }

  void selectImages() async {
    final res = await pickImages();
    setState(() {
      images = res;
    });
  }

  void sellProduct() {
    if (_addProductFormKey.currentState!.validate() &&
        images.isNotEmpty) {
      adminServices.sellProduct(
        context: context,
        name: productNameController.text,
        description: descriptionController.text,
        price: double.parse(priceController.text),
        quantity: double.parse(quantityController.text),
        category: category,
        images: images,
      );
    } else if (images.isEmpty) {
      showSnackBar(context, 'Please select product images');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: GlobalVariables.appBarGradient,
          ),
        ),
        title: const Text(
          'Add Product',
          style: TextStyle(
            color: GlobalVariables.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(GlobalVariables.spaceM),
        child: Form(
          key: _addProductFormKey,
          child: Column(
            children: [
              images.isNotEmpty
                  ? CarouselSlider(
                      items: images
                          .map(
                            (image) => Image.file(
                              image,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          )
                          .toList(),
                      options: CarouselOptions(
                        height: 220,
                        viewportFraction: 1,
                      ),
                    )
                  : GestureDetector(
                      onTap: selectImages,
                      child: DottedBorder(
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(
                            GlobalVariables.radiusM),
                        dashPattern: const [8, 4],
                        color: GlobalVariables.borderColor,
                        strokeCap: StrokeCap.round,
                        child: Container(
                          width: double.infinity,
                          height: 170,
                          decoration: BoxDecoration(
                            color: GlobalVariables.fieldFillColor,
                            borderRadius: BorderRadius.circular(
                              GlobalVariables.radiusM,
                            ),
                          ),
                          child: const Column(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.cloud_upload_outlined,
                                size: 45,
                                color:
                                    GlobalVariables.primaryColorDark,
                              ),
                              SizedBox(
                                  height:
                                      GlobalVariables.spaceM),
                              Text(
                                'Select Product Images',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: GlobalVariables
                                      .textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

              const SizedBox(height: GlobalVariables.spaceL),

              CustomTextField(
                controller: productNameController,
                hintText: 'Product Name',
              ),

              const SizedBox(height: GlobalVariables.spaceM),

              CustomTextField(
                controller: descriptionController,
                hintText: 'Description',
                maxLines: 7,
              ),

              const SizedBox(height: GlobalVariables.spaceM),

              CustomTextField(
                controller: priceController,
                hintText: 'Price',
              ),

              const SizedBox(height: GlobalVariables.spaceM),

              CustomTextField(
                controller: quantityController,
                hintText: 'Quantity',
              ),

              const SizedBox(height: GlobalVariables.spaceM),

              DropdownButtonFormField<String>(
                initialValue: category,
                decoration: const InputDecoration(
                  labelText: 'Category',
                ),
                icon: const Icon(
                  Icons.keyboard_arrow_down_rounded,
                ),
                items: productCategories
                    .map(
                      (item) => DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      category = value;
                    });
                  }
                },
              ),

              const SizedBox(height: GlobalVariables.spaceL),

              CustomButton(
                text: 'Sell',
                onTap: sellProduct,
              ),
            ],
          ),
        ),
      ),
    );
  }
}