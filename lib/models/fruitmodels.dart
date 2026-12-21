import 'package:flutter_application_1/core/core.dart';

class FruitResult {
  const FruitResult({
    required this.imagePath,
    required this.name,
    required this.confidence,
    required this.calories,
    required this.origin,
    required this.season,
    required this.color,
    required this.taste,
    required this.storage,
  });

  final String imagePath;
  final String name;
  final double confidence;
  final String calories;
  final String origin;
  final String season;
  final String color;
  final String taste;
  final String storage;

  factory FruitResult.fromJson(Map<String, dynamic> json) {
    final info = (json['info'] as Map<String, dynamic>?) ?? {};
    String field(String key) => (info[key] ?? '-').toString();
    final name = json['fruit'] as String;

    return FruitResult(
      imagePath: AppAssets.fruitImage(name),
      name: name,
      confidence: (json['confidence'] as num).toDouble(),
      calories: field('calories'),
      origin: field('origin'),
      season: field('season'),
      color: field('color'),
      taste: field('taste'),
      storage: field('storage'),
    );
  }
}
