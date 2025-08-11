class Product {
  final String name;
  final String description;
  final double price;
  final int quality;
  final String images;
  final int installmentPlanId;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.quality,
    required this.images,
    required this.installmentPlanId,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quality: json['quality'] ?? 0,
      images: json['images'] ?? '',
      installmentPlanId: json['installmentId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'quality': quality,
      'images': images,
      'installmentPlanId': installmentPlanId,
    };
  }

  String get formattedPrice {
    return '\$${price.toStringAsFixed(2)}';
  }

  String get qualityPercentage {
    return '$quality';
  }

  String get shortDescription {
    if (description.length <= 100) {
      return description;
    }
    return '${description.substring(0, 100)}...';
  }

  bool get isHighQuality {
    return quality >= 70;
  }

  bool get isExpensive {
    return price >= 10000;
  }

  bool get hasImage {
    return images.isNotEmpty;
  }
}
