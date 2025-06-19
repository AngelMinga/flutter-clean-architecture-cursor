import '../../domain/entities/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.title,
    required super.description,
    required super.ingredients,
    required super.steps,
    required super.imageUrl,
    required super.preparationTimeMinutes,
    required super.difficulty,
    required super.authorId,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) => RecipeModel(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        ingredients: List<String>.from(json['ingredients'] ?? []),
        steps: List<String>.from(json['steps'] ?? []),
        imageUrl: json['imageUrl'],
        preparationTimeMinutes: json['preparationTimeMinutes'],
        difficulty: json['difficulty'],
        authorId: json['authorId'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'ingredients': ingredients,
        'steps': steps,
        'imageUrl': imageUrl,
        'preparationTimeMinutes': preparationTimeMinutes,
        'difficulty': difficulty,
        'authorId': authorId,
      };
} 