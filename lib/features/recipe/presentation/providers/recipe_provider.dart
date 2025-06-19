import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/recipe_local_data_source.dart';
import '../../data/repositories/recipe_repository_impl.dart';
import '../../domain/usecases/get_recipe.dart';

final recipeRepositoryProvider = Provider((ref) {
  return RecipeRepositoryImpl(dataSource: RecipeLocalDataSource());
});

final getRecipesProvider = Provider((ref) {
  return GetRecipes(ref.read(recipeRepositoryProvider));
});

final recipesProvider = FutureProvider((ref) async {
  final getRecipes = ref.read(getRecipesProvider);
  return getRecipes();
});

final getRecipesByAuthorIdProvider = Provider((ref) {
  return GetRecipesByAuthorId(ref.read(recipeRepositoryProvider));
}); 