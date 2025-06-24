import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/nutrition_helper.dart';
import '../../../user/presentation/providers/user_provider.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_history.dart';
import '../providers/recipe_provider.dart';

class RecipeDetailScreen extends ConsumerWidget {
  final Recipe recipe;
  const RecipeDetailScreen({required this.recipe, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeUserAsync = ref.watch(activeUserProvider);
    return Scaffold(
      appBar: AppBar(title: Text(recipe.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (recipe.imageUrl.isNotEmpty)
              Center(
                child: Image.network(recipe.imageUrl, height: 180, fit: BoxFit.cover),
              ),
            const SizedBox(height: 16),
            Text(recipe.description, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 16),
            Row(
              children: [
                Chip(label: Text('${recipe.preparationTimeMinutes} min')),
                const SizedBox(width: 8),
                Chip(label: Text(recipe.difficulty)),
              ],
            ),
            const SizedBox(height: 16),
            Text('Ingredientes', style: Theme.of(context).textTheme.titleLarge),
            ...recipe.ingredients.map((i) => Text('• $i')).toList(),
            const SizedBox(height: 16),
            Text('Pasos', style: Theme.of(context).textTheme.titleLarge),
            ...recipe.steps.asMap().entries.map((entry) => Text('${entry.key + 1}. ${entry.value}')).toList(),
            const SizedBox(height: 24),
            activeUserAsync.when(
              data: (user) =>
              user == null
                  ? Container()
                  : Center(
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.check),
                        label: Text('Registrar como preparada'),
                        onPressed: () async {
                          // Personalización: calorías estimadas por ingredientes y objetivo
                          final nutrition = NutritionHelper.calculate(user);
                          // Ejemplo: calorías receta = calorías recomendadas * (preparationTimeMinutes / 60) * factor dificultad
                          double factor = 1.0;
                          if (recipe.difficulty.toLowerCase() == 'fácil')
                            factor = 0.8;
                          if (recipe.difficulty.toLowerCase() == 'alto')
                            factor = 1.2;
                          final calories = (nutrition.calories * (recipe
                              .preparationTimeMinutes / 60) * factor).round();
                          final addHistory = ref.read(addRecipeHistoryProvider);
                          await addHistory(
                            RecipeHistory(
                              userId: user.id,
                              recipeId: recipe.id,
                              date: DateTime.now(),
                              calories: calories,
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('¡Receta registrada en el historial!')),
                          );
                        },
                      ),
                    ),
              loading: () => Center(child: CircularProgressIndicator()),
              error: (e, _) => Container(),
            ),
          ],
        ),
      ),
    );
  }
} 