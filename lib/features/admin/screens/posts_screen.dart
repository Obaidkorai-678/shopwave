import 'package:flutter/material.dart';
import 'package:shopwave/common/widgets/empty_state.dart';
import 'package:shopwave/common/widgets/skeleton.dart';
import 'package:shopwave/constants/global_variables.dart';
import 'package:shopwave/features/account/widgets/single_product.dart';
import 'package:shopwave/features/admin/screens/add_product_screen.dart';
import 'package:shopwave/features/admin/services/admin_services.dart';
import 'package:shopwave/models/product.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  List<Product>? products;
  final AdminServices adminServices = AdminServices();

  @override
  void initState() {
    super.initState();
    fetchAllProducts();
  }

  Future<void> fetchAllProducts() async {
    products = await adminServices.fetchAllProducts(context);
    setState(() {});
  }

  void deleteProduct(Product product, int index) {
    adminServices.deleteProduct(
      context: context,
      product: product,
      onSuccess: () {
        products!.removeAt(index);
        setState(() {});
      },
    );
  }

  void navigateToAddProduct() {
    Navigator.pushNamed(context, AddProductScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    if (products == null) {
      return Scaffold(
        backgroundColor: GlobalVariables.scaffoldColor,
        body: _buildLoading(),
      );
    }

    return Scaffold(
      backgroundColor: GlobalVariables.scaffoldColor,
      body: products!.isEmpty
          ? const EmptyState(
              icon: Icons.inventory_2_outlined,
              title: 'No products yet',
              message: 'Tap the button below to add your first product.',
            )
          : GridView.builder(
              padding: const EdgeInsets.all(GlobalVariables.spaceM),
              itemCount: products!.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: GlobalVariables.spaceM,
                mainAxisSpacing: GlobalVariables.spaceM,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final productData = products![index];

                return Container(
                  decoration: BoxDecoration(
                    color: GlobalVariables.surfaceColor,
                    borderRadius:
                        BorderRadius.circular(GlobalVariables.radiusM),
                    border: Border.all(
                      color: GlobalVariables.borderColor,
                    ),
                    boxShadow: GlobalVariables.subtleShadow,
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: SingleProduct(
                            image: productData.images[0],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          productData.name,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Text(
                              '\$${productData.price}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () =>
                                deleteProduct(productData, index),
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: navigateToAddProduct,
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildLoading() {
    return GridView.builder(
      padding: const EdgeInsets.all(GlobalVariables.spaceM),
      itemCount: 6,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: GlobalVariables.spaceM,
        mainAxisSpacing: GlobalVariables.spaceM,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (_, __) => const Skeleton(
        height: double.infinity,
        radius: GlobalVariables.radiusM,
      ),
    );
  }
}