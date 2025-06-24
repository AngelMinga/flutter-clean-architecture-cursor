import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/nutrition_helper.dart';
import '../../../recipe/domain/entities/recipe_history.dart';
import '../../../recipe/presentation/providers/recipe_provider.dart';
import '../../../recipe/presentation/screens/recipe_detail_screen.dart';
import '../providers/user_provider.dart';
import 'profile_edit_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeUserAsync = ref.watch(activeUserProvider);
    final recommendedRecipesAsync = ref.watch(recommendedRecipesProvider);
    final allRecipesAsync = ref.watch(recipesProvider);
    return Scaffold(
      body: activeUserAsync.when(
        data: (user) {
          if (user == null) {
            return Center(child: Text('No hay usuarios registrados.'));
          }
          final nutrition = NutritionHelper.calculate(user);
          final getRecipeHistoryByUser = ref.read(getRecipeHistoryByUserProvider);
          return FutureBuilder<List<RecipeHistory>>(
            future: getRecipeHistoryByUser(user.id),
            builder: (context, snapshot) {
              final history = snapshot.data ?? [];
              final totalCalories = history.fold<int>(0, (sum, h) => sum + h.calories);
              final favoriteRecipeId = history.isEmpty
                  ? null
                  : (history.fold<Map<String, int>>({}, (map, h) {
                        map[h.recipeId] = (map[h.recipeId] ?? 0) + 1;
                        return map;
                      })
                        ..removeWhere((key, value) => value == 0))
                      .entries
                      .reduce((a, b) => a.value > b.value ? a : b)
                      .key;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundImage: NetworkImage(user.avatarUrl),
                          radius: 40,
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.name,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            Text(
                              user.email,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Perfil nutricional', style: Theme
                                .of(context)
                                .textTheme
                                .titleLarge),
                            const SizedBox(height: 8),
                            Text('Edad: ${user.age ?? '-'} años'),
                            Text('Peso: ${user.weight ?? '-'} kg'),
                            Text('Altura: ${user.height ?? '-'} cm'),
                            Text('Actividad física: ${user.activityLevel ?? '-'}'),
                            Text('Objetivo: ${user.goal ?? '-'}'),
                            const SizedBox(height: 8),
                            ElevatedButton(
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProfileEditScreen(user: user),
                                  ),
                                );
                                ref.refresh(usersProvider);
                              },
                              child: Text('Editar perfil'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Historial de recetas preparadas', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 8),
                            history.isEmpty
                                ? Text('No hay historial.')
                                : Column(
                                    children: history.map((h) => ListTile(
                                      title: Text('Receta ID: ${h.recipeId}'),
                                      subtitle: Text('Fecha: ${h.date.toLocal().toString().split(' ')[0]} - Calorías: ${h.calories}'),
                                    )).toList(),
                                  ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Estadísticas', style: Theme.of(context).textTheme.titleLarge),
                            const SizedBox(height: 8),
                            Text('Recetas preparadas: ${history.length}'),
                            Text('Promedio de calorías consumidas: ${history.isEmpty ? 0 : (totalCalories / history.length).round()} kcal'),
                            Row(
                              children: [
                                Text('Receta favorita: '),
                                if (favoriteRecipeId != null)
                                  allRecipesAsync.when(
                                    data: (recipes) {
                                      final fav = recipes.firstWhereOrNull((
                                          r) => r.id == favoriteRecipeId);
                                      if (fav != null) {
                                        return GestureDetector(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    RecipeDetailScreen(
                                                        recipe: fav),
                                              ),
                                            );
                                          },
                                          child: Text(fav.title,
                                              style: TextStyle(color: Theme
                                                  .of(context)
                                                  .colorScheme
                                                  .primary,
                                                  decoration: TextDecoration
                                                      .underline)),
                                        );
                                      }
                                      return Text('-');
                                    },
                                    loading: () => Text('...'),
                                    error: (e, _) => Text('-'),
                                  )
                                else
                                  Text('-'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Requerimientos diarios recomendados',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text('Calorías: ${nutrition.calories} kcal'),
                            Text('Proteínas: ${nutrition.protein} g'),
                            Text('Carbohidratos: ${nutrition.carbs} g'),
                            Text('Grasas: ${nutrition.fat} g'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Recomendaciones de recetas',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            recommendedRecipesAsync.when(
                              data: (recipes) => recipes.isEmpty
                                  ? Text('No hay recomendaciones disponibles.')
                                  : Column(
                                      children: recipes
                                          .map(
                                            (r) => ListTile(
                                              title: Text(r.title),
                                              subtitle: Text(r.description),
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (_) =>
                                                        RecipeDetailScreen(
                                                          recipe: r,
                                                        ),
                                                  ),
                                                );
                                              },
                                            ),
                                          )
                                          .toList(),
                                    ),
                              loading: () =>
                                  Center(child: CircularProgressIndicator()),
                              error: (e, _) => Text('Error: $e'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Aquí puedes agregar widgets para historial, estadísticas y recomendaciones
                  ],
                ),
              );
            },
          );
        },
        loading: () => Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
