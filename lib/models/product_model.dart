class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final double price;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    this.tagline = '',
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    double parsePrice(dynamic priceValue) {
      if (priceValue is double) return priceValue;
      if (priceValue is int) return priceValue.toDouble();
      if (priceValue is String) {
        String cleaned = priceValue.replaceAll(RegExp(r'[\$,]'), '');
        return double.tryParse(cleaned) ?? 0.0;
      }
      return 0.0;
    }

    return Product(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      name: json['name'] ?? json['title'] ?? '',
      tagline: json['tagline'] ?? json['category'] ?? '',
      description: json['description'] ?? '',
      price: parsePrice(json['price']),
      imageUrl: json['image'] ?? json['imageUrl'] ?? json['thumbnail'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
    };
  }
}
