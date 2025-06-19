// recipe_repository.dart

import '../entities/recipe.dart';
import '../entities/recipe_history.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> getAllRecipes();
  Future<Recipe?> getRecipeById(String id);
  Future<List<Recipe>> getRecipesByAuthorId(String authorId);
  Future<void> addRecipe(Recipe recipe);
  Future<void> updateRecipe(Recipe recipe);
  Future<void> deleteRecipe(String id);
  // Historial
  Future<void> addRecipeHistory(RecipeHistory history);
  Future<List<RecipeHistory>> getRecipeHistoryByUser(String userId);
} 