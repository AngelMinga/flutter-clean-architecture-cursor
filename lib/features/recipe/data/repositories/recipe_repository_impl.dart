import '../../domain/repositories/recipe_repository.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_history.dart';
import '../datasources/recipe_local_data_source.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeDataSource dataSource;
  RecipeRepositoryImpl({required this.dataSource});

  @override
  Future<List<Recipe>> getAllRecipes() => dataSource.getAllRecipes();

  @override
  Future<Recipe?> getRecipeById(String id) => dataSource.getRecipeById(id);

  @override
  Future<List<Recipe>> getRecipesByAuthorId(String authorId) => dataSource.getRecipesByAuthorId(authorId);

  @override
  Future<void> addRecipe(Recipe recipe) => dataSource.addRecipe(recipe);

  @override
  Future<void> updateRecipe(Recipe recipe) => dataSource.updateRecipe(recipe);

  @override
  Future<void> deleteRecipe(String id) => dataSource.deleteRecipe(id);

  @override
  Future<void> addRecipeHistory(RecipeHistory history) => dataSource.addRecipeHistory(history);

  @override
  Future<List<RecipeHistory>> getRecipeHistoryByUser(String userId) => dataSource.getRecipeHistoryByUser(userId);
} 