import 'package:flutter/material.dart';
import '../../../../app/routes.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key});

  final List<Map<String, dynamic>> mainCategories = const [
    {
      'title': 'رجالي',
      'icon': Icons.man,
      'color': Color(0xFFD4E6F1),
      'gradient': [Color(0xFF2A4B7C), Color(0xFF1E3A5F)],
    },
    {
      'title': 'نسائي',
      'icon': Icons.woman,
      'color': Color(0xFFFADBD8),
      'gradient': [Color(0xFFE76F51), Color(0xFFC0392B)],
    },
    {
      'title': 'أطفال',
      'icon': Icons.child_care,
      'color': Color(0xFFD5F5E3),
      'gradient': [Color(0xFF27AE60), Color(0xFF1E8449)],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: mainCategories.length,
        itemBuilder: (context, index) {
          final cat = mainCategories[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                Routes.subCategories,
                arguments: cat['title'],
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: cat['gradient'],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (cat['gradient'][0] as Color).withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: -20,
                    right: -20,
                    child: Icon(
                      cat['icon'],
                      size: 120,
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          cat['icon'],
                          size: 42,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          cat['title'],
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'تسوق الآن',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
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