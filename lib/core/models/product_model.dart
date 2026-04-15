class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String description;
  final List<String> sizes;
  final List<String> colors;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.description = '',
    this.sizes = const ['S', 'M', 'L', 'XL'],
    this.colors = const ['أسود', 'أبيض', 'أزرق'],
  });
}