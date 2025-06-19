import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/recipe_local_data_source.dart';

final recipesProvider = FutureProvider((ref) async {
  final dataSource = MockRecipeDataSource();
  return dataSource.getAllRecipes();
}); 