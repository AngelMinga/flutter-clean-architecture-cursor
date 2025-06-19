import '../../domain/entities/recipe.dart';

class RecipeModel extends Recipe {
  RecipeModel({required super.id, required super.title, required super.description});

  factory RecipeModel.fromJson(Map<String, dynamic> json) => RecipeModel(
        id: json['id'],
        title: json['title'],
        description: json['description'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
      };
} 