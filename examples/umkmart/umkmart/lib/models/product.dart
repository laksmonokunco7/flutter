import 'package:flutter/material.dart';

class Product {
  final String name;
  final String price;
  final String image;
  final String seller;
  final double rating;

  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.seller,
    required this.rating,
  });
}

class Category {
  final String name;
  final String icon;

  Category({required this.name, required this.icon});
}

class BannerPromo {
  final String title;
  final String subtitle;
  final Gradient gradient;

  BannerPromo({
    required this.title,
    required this.subtitle,
    required this.gradient,
  });
}
