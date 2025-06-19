// get_recipe.dart

import '../entities/recipe.dart';
import '../repositories/recipe_repository.dart';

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