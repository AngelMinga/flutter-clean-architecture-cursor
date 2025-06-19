// recipe_local_data_source.dart

import '../../../../core/storage/database_helper.dart';
import '../../domain/entities/recipe.dart';
import 'dart:convert';

abstract class RecipeDataSource {
  Future<List<Recipe>> getAllRecipes();
  Future<Recipe?> getRecipeById(String id);
  Future<List<Recipe>> getRecipesByAuthorId(String authorId);
  Future<void> addRecipe(Recipe recipe);
  Future<void> updateRecipe(Recipe recipe);
  Future<void> deleteRecipe(String id);
}

class RecipeLocalDataSource implements RecipeDataSource {
  final dbHelper = DatabaseHelper();

  @override
  Future<List<Recipe>> getAllRecipes() async {
    final db = await dbHelper.database;
    final maps = await db.query('recipes');
    return maps.map((e) => Recipe(
      id: e['id'] as String,
      title: e['title'] as String,
      description: e['description'] as String,
      ingredients: List<String>.from(jsonDecode(e['ingredients'] as String)),
      steps: List<String>.from(jsonDecode(e['steps'] as String)),
      imageUrl: e['imageUrl'] as String,
      preparationTimeMinutes: e['preparationTimeMinutes'] as int,
      difficulty: e['difficulty'] as String,
      authorId: e['authorId'] as String,
    )).toList();
  }

  @override
  Future<Recipe?> getRecipeById(String id) async {
    final db = await dbHelper.database;
    final maps = await db.query('recipes', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) {
      final e = maps.first;
      return Recipe(
        id: e['id'] as String,
        title: e['title'] as String,
        description: e['description'] as String,
        ingredients: List<String>.from(jsonDecode(e['ingredients'] as String)),
        steps: List<String>.from(jsonDecode(e['steps'] as String)),
        imageUrl: e['imageUrl'] as String,
        preparationTimeMinutes: e['preparationTimeMinutes'] as int,
        difficulty: e['difficulty'] as String,
        authorId: e['authorId'] as String,
      );
    }
    return null;
  }

  @override
  Future<List<Recipe>> getRecipesByAuthorId(String authorId) async {
    final db = await dbHelper.database;
    final maps = await db.query('recipes', where: 'authorId = ?', whereArgs: [authorId]);
    return maps.map((e) => Recipe(
      id: e['id'] as String,
      title: e['title'] as String,
      description: e['description'] as String,
      ingredients: List<String>.from(jsonDecode(e['ingredients'] as String)),
      steps: List<String>.from(jsonDecode(e['steps'] as String)),
      imageUrl: e['imageUrl'] as String,
      preparationTimeMinutes: e['preparationTimeMinutes'] as int,
      difficulty: e['difficulty'] as String,
      authorId: e['authorId'] as String,
    )).toList();
  }

  @override
  Future<void> addRecipe(Recipe recipe) async {
    final db = await dbHelper.database;
    await db.insert('recipes', {
      'id': recipe.id,
      'title': recipe.title,
      'description': recipe.description,
      'ingredients': jsonEncode(recipe.ingredients),
      'steps': jsonEncode(recipe.steps),
      'imageUrl': recipe.imageUrl,
      'preparationTimeMinutes': recipe.preparationTimeMinutes,
      'difficulty': recipe.difficulty,
      'authorId': recipe.authorId,
    });
  }

  @override
  Future<void> updateRecipe(Recipe recipe) async {
    final db = await dbHelper.database;
    await db.update('recipes', {
      'title': recipe.title,
      'description': recipe.description,
      'ingredients': jsonEncode(recipe.ingredients),
      'steps': jsonEncode(recipe.steps),
      'imageUrl': recipe.imageUrl,
      'preparationTimeMinutes': recipe.preparationTimeMinutes,
      'difficulty': recipe.difficulty,
      'authorId': recipe.authorId,
    }, where: 'id = ?', whereArgs: [recipe.id]);
  }

  @override
  Future<void> deleteRecipe(String id) async {
    final db = await dbHelper.database;
    await db.delete('recipes', where: 'id = ?', whereArgs: [id]);
  }
} 