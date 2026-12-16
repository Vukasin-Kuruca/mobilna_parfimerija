import 'package:flutter/material.dart';

enum PerfumeCategory { men, women, unisex }

extension PerfumeCategoryLabel on PerfumeCategory {
  String get label => switch (this) {
        PerfumeCategory.men => 'Za njega',
        PerfumeCategory.women => 'Za nju',
        PerfumeCategory.unisex => 'Uniseks',
      };
}

class Perfume {
  const Perfume({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.family,
    required this.basePrice,
    required this.rating,
    required this.shape,
    required this.liquid,
    required this.topNotes,
    required this.heartNotes,
    required this.baseNotes,
    required this.description,
    this.isNew = false,
    this.isBestseller = false,
  });

  final String id, name, brand, family, description;
  final PerfumeCategory category;

 
  final int basePrice;
  final double rating;

  
  final int shape;
  final Color liquid;
  final List<String> topNotes, heartNotes, baseNotes;
  final bool isNew, isBestseller;

  List<String> get allNotes => [...topNotes, ...heartNotes, ...baseNotes];

  
  int priceFor(int ml) {
    final double m = switch (ml) {
      30 => 0.65,
      100 => 1.75,
      _ => 1.0,
    };
    return ((basePrice * m) / 10).round() * 10;
  }
}