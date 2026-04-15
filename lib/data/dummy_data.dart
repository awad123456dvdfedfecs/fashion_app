import 'package:flutter/material.dart';
import '../core/models/product_model.dart';
import '../core/models/sub_category_model.dart';

class DummyData {
  static final List<Map<String, dynamic>> mainCategories = [
    {
      'title': 'رجالي',
      'icon': Icons.man,
      'gradient': [const Color(0xFF2A4B7C), const Color(0xFF1E3A5F)],
    },
    {
      'title': 'نسائي',
      'icon': Icons.woman,
      'gradient': [const Color(0xFFE76F51), const Color(0xFFC0392B)],
    },
    {
      'title': 'أطفال',
      'icon': Icons.child_care,
      'gradient': [const Color(0xFF27AE60), const Color(0xFF1E8449)],
    },
  ];

  static List<SubCategory> getSubCategories(String mainCategory) {
    const names = [
      'ملابس رسمية',
      'كاجوال',
      'رياضية',
      'أحذية',
      'إكسسوارات',
      'حقائب',
      'نظارات',
    ];
    const icons = [
      Icons.business_center,
      Icons.weekend,
      Icons.directions_run,
      Icons.ice_skating,
      Icons.watch,
      Icons.shopping_bag,
      Icons.remove_red_eye,
    ];
    return List.generate(
      7,
      (i) => SubCategory(name: names[i], icon: icons[i]),
    );
  }

  static List<Product> getProductsForSubCategory(String subName) {
    return List.generate(6, (index) {
      final imageId = 200 + (subName.hashCode % 100) + index;
      return Product(
        id: '$subName-$index',
        name: _getProductName(subName, index),
        price: 99.99 + (index * 25.0),
        imageUrl: 'https://picsum.photos/id/$imageId/400/500',
        description: 'منتج عالي الجودة من فئة $subName، مصمم بعناية لراحتك وأناقتك.',
        sizes: ['S', 'M', 'L', 'XL'],
        colors: ['أسود', 'أبيض', 'كحلي', 'رمادي'],
      );
    });
  }

  static String _getProductName(String subName, int index) {
    final names = {
      'ملابس رسمية': ['قميص كلاسيك', 'بدلة رسمية', 'بنطلون قماش', 'جاكت رسمي', 'قميص بياقة', 'طقم كامل'],
      'كاجوال': ['تيشيرت قطني', 'جينز سليم', 'هودي مريح', 'شورت كاجوال', 'قميص منقوش', 'بنطلون كتان'],
      'رياضية': ['طقم رياضي', 'حذاء جري', 'تيشيرت دراي فت', 'شورت رياضي', 'ليقنز', 'جاكت رياضي'],
      'أحذية': ['حذاء رياضي', 'حذاء كلاسيك', 'بوت شتوي', 'صندل صيفي', 'حذاء لوفر', 'سنيكرز'],
      'إكسسوارات': ['ساعة يد', 'سوار جلد', 'محفظة', 'حزام', 'نظارة شمسية', 'قبعة'],
      'حقائب': ['حقيبة يد', 'حقيبة ظهر', 'حقيبة كروس', 'حقيبة سفر', 'محفظة نسائية', 'حقيبة تسوق'],
      'نظارات': ['نظارة شمسية', 'نظارة طبية', 'نظارة كلاسيك', 'نظارة رياضية', 'نظارة أفياتور', 'نظارة مستديرة'],
    };
    final list = names[subName] ?? ['منتج $subName'];
    return list[index % list.length];
  }

  static List<Product> get featuredProducts => [
        Product(
          id: 'f1',
          name: 'طقم رجالي كامل',
          price: 599.99,
          imageUrl: 'https://picsum.photos/id/1015/400/500',
          description: 'طقم رسمي فاخر مع قميص وبنطلون، مثالي للمناسبات.',
        ),
        Product(
          id: 'f2',
          name: 'فستان سهرة نسائي',
          price: 899.99,
          imageUrl: 'https://picsum.photos/id/103/400/500',
          description: 'فستان أنيق باللون الأسود لحفلات السهرة.',
        ),
        Product(
          id: 'f3',
          name: 'حذاء أطفال رياضي',
          price: 189.99,
          imageUrl: 'https://picsum.photos/id/108/400/500',
          description: 'حذاء رياضي مريح للأطفال مع إضاءة LED.',
        ),
        Product(
          id: 'f4',
          name: 'حقيبة يد نسائية',
          price: 449.99,
          imageUrl: 'https://picsum.photos/id/26/400/500',
          description: 'حقيبة جلد فاخرة بتصميم عصري.',
        ),
      ];

  static List<Product> get latestProducts => [
        Product(
          id: 'l1',
          name: 'قميص صيفي',
          price: 149.99,
          imageUrl: 'https://picsum.photos/id/20/400/500',
          description: 'قميص خفيف مناسب للصيف.',
        ),
        Product(
          id: 'l2',
          name: 'حذاء كاجوال',
          price: 299.99,
          imageUrl: 'https://picsum.photos/id/30/400/500',
          description: 'حذاء مريح للاستخدام اليومي.',
        ),
        Product(
          id: 'l3',
          name: 'حقيبة ظهر',
          price: 199.99,
          imageUrl: 'https://picsum.photos/id/40/400/500',
          description: 'حقيبة ظهر عملية بسعة كبيرة.',
        ),
        Product(
          id: 'l4',
          name: 'نظارة شمسية',
          price: 89.99,
          imageUrl: 'https://picsum.photos/id/50/400/500',
          description: 'نظارة شمسية بحماية UV.',
        ),
      ];
}