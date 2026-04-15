import 'package:flutter/material.dart';

class SubCategory {
  final String name;
  final IconData icon;
  final String imageUrl;

  SubCategory({
    required this.name,
    required this.icon,
    this.imageUrl = '',
  });
}