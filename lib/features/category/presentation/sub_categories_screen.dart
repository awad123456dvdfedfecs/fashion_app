import 'package:flutter/material.dart';
import '../../../app/routes.dart';
import '../../../app/theme.dart';
import '../../../core/widgets/custom_app_bar.dart';
import '../../../data/dummy_data.dart';
import '../../../core/models/sub_category_model.dart';   // ✅ استيراد النوع

class SubCategoriesScreen extends StatelessWidget {
  final String mainCategory;
  const SubCategoriesScreen({super.key, required this.mainCategory});

  @override
  Widget build(BuildContext context) {
    final subCats = DummyData.getSubCategories(mainCategory);

    return Scaffold(
      appBar: CustomAppBar(
        title: mainCategory,
        showBackButton: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: subCats.length,
        itemBuilder: (context, index) {
          final sub = subCats[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                Routes.productsList,
                arguments: sub,
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      sub.icon,
                      size: 36,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    sub.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${DummyData.getProductsForSubCategory(sub.name).length} منتج',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}