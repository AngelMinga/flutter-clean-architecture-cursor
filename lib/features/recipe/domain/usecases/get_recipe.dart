// get_recipe.dart

import '../entities/recipe.dart';
import '../repositories/recipe_repository.dart';
import '../entities/recipe_history.dart';

class GetRecipes {
  final RecipeRepository repository;
  GetRecipes(this.repository);

  Future<List<Recipe>> call() => repository.getAllRecipes();
}

class GetRecipeById {
  final RecipeRepository repository;
  GetRecipeById(this.repository);

  Future<Recipe?> call(String id) => repository.getRecipeById(id);
}

class GetRecipesByAuthorId {
  final RecipeRepository repository;
  GetRecipesByAuthorId(this.repository);

  Future<List<Recipe>> call(String authorId) => repository.getRecipesByAuthorId(authorId);
}

class AddRecipeHistory {
  final RecipeRepository repository;
  AddRecipeHistory(this.repository);
  Future<void> call(RecipeHistory history) => repository.addRecipeHistory(history);
}

class GetRecipeHistoryByUser {
  final RecipeRepository repository;
  GetRecipeHistoryByUser(this.repository);
  Future<List<RecipeHistory>> call(String userId) => repository.getRecipeHistoryByUser(userId);
} 