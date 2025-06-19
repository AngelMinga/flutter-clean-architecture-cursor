import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/recipe_local_data_source.dart';
import '../../data/repositories/recipe_repository_impl.dart';
import '../../domain/usecases/get_recipe.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_history.dart';
import '../../../user/presentation/providers/user_provider.dart';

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

final recommendedRecipesProvider = FutureProvider<List<Recipe>>((ref) async {
  final getRecipes = ref.read(getRecipesProvider);
  final recipes = await getRecipes();
  final usersAsync = await ref.watch(usersProvider.future);
  if (usersAsync.isEmpty) return [];
  final user = usersAsync.first;
  if (user.goal?.toLowerCase() == 'perder peso') {
    return recipes.where((r) => r.preparationTimeMinutes < 30 && r.difficulty.toLowerCase() != 'alto').toList();
  } else if (user.goal?.toLowerCase() == 'ganar músculo') {
    return recipes.where((r) => r.preparationTimeMinutes > 30).toList();
  } else {
    return recipes;
  }
});

final addRecipeHistoryProvider = Provider((ref) {
  return AddRecipeHistory(ref.read(recipeRepositoryProvider));
});

final getRecipeHistoryByUserProvider = Provider((ref) {
  return GetRecipeHistoryByUser(ref.read(recipeRepositoryProvider));
}); 