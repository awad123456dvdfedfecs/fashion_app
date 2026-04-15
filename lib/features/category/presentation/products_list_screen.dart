import 'package:flutter/material.dart';
import '../../../app/routes.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../core/widgets/product_card.dart';
import '../../../data/dummy_data.dart';
import '../../../core/models/sub_category_model.dart';   // ✅ هذا السطر بالضبط

class ProductsListScreen extends StatelessWidget {
  final SubCategory subCategory;
  const ProductsListScreen({super.key, required this.subCategory});

  @override
  Widget build(BuildContext context) {
    final products = DummyData.getProductsForSubCategory(subCategory.name);

    return Scaffold(
      appBar: CustomAppBar(
        title: subCategory.name,
        showBackButton: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.filter_list),
          ),
        ],
      ),
      body: products.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'لا توجد منتجات حالياً',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      Routes.productDetail,
                      arguments: product,
                    );
                  },
                );
              },
            ),
    );
  }
}