class Product {
  final String? id;
  final String name;
  final String description;
  final String category;
  final int price;
  final double rating;
  final int reviews;
  final String imageUrl;
  final int stock;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Product({
    this.id,
    required this.name,
    this.description = '',
    required this.category,
    required this.price,
    this.rating = 0.0,
    this.reviews = 0,
    this.imageUrl = '☕',
    this.stock = 0,
    this.createdAt,
    this.updatedAt,
  });

  // Convert Product ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'price': price,
      'rating': rating,
      'reviews': reviews,
      'image_url': imageUrl,
      'stock': stock,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Convert JSON ke Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString(),

      name: json['name']?.toString() ?? '',

      description: json['description']?.toString() ?? '',

      category: json['category']?.toString() ?? '',

      price: int.tryParse(json['price'].toString()) ?? 0,

      rating: double.tryParse(json['rating'].toString()) ?? 0.0,

      reviews: int.tryParse(json['reviews'].toString()) ?? 0,

      imageUrl: json['image_url']?.toString() ?? '☕',

      stock: int.tryParse(json['stock'].toString()) ?? 0,

      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'].toString())
          : null,

      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString())
          : null,
    );
  }

  Product copyWith({
    String? id,
    String? name,
    String? description,
    String? category,
    int? price,
    double? rating,
    int? reviews,
    String? imageUrl,
    int? stock,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      imageUrl: imageUrl ?? this.imageUrl,
      stock: stock ?? this.stock,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price)';
  }
}