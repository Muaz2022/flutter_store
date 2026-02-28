import 'package:equatable/equatable.dart';

class Rating extends Equatable {
  final double rate;
  final int count;

  const Rating({required this.rate, required this.count});

  @override
  List<Object?> get props => [rate, count];
}

class Product extends Equatable {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final Rating rating;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });

  String get formattedPrice => '${price.toStringAsFixed(2)} \$';

  String get categoryAr {
    const map = {
      "men's clothing": "ملابس رجالية",
      "women's clothing": "ملابس نسائية",
      "jewelery": "مجوهرات",
      "electronics": "إلكترونيات",
    };
    return map[category] ?? category;
  }

  @override
  List<Object?> get props => [id];
}
