class Meal {
  final String id;
  final String name;
  final String description;
  final String type; // breakfast, lunch, dinner, snack, supplement
  final String timing; // when to eat/take
  final List<String> ingredients;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final String imageUrl;
  final List<String> instructions;
  final bool isSupplement;

  Meal({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.timing,
    required this.ingredients,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.imageUrl,
    required this.instructions,
    required this.isSupplement,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      type: json['type'],
      timing: json['timing'],
      ingredients: List<String>.from(json['ingredients']),
      calories: json['calories'],
      protein: json['protein'].toDouble(),
      carbs: json['carbs'].toDouble(),
      fats: json['fats'].toDouble(),
      imageUrl: json['imageUrl'],
      instructions: List<String>.from(json['instructions']),
      isSupplement: json['isSupplement'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'type': type,
      'timing': timing,
      'ingredients': ingredients,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fats': fats,
      'imageUrl': imageUrl,
      'instructions': instructions,
      'isSupplement': isSupplement,
    };
  }
}
