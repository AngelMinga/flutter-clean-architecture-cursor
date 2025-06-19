import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/recipe_provider.dart';
import 'recipe_detail_screen.dart';
import 'recipe_form_screen.dart';

class RecipesByUserScreen extends ConsumerWidget {
  final String userId;
  final String userName;
  const RecipesByUserScreen({required this.userId, required this.userName, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final getRecipesByAuthorId = ref.read(getRecipesByAuthorIdProvider);
    return Scaffold(
      appBar: AppBar(title: Text('Recetas de $userName')),
      body: FutureBuilder(
        future: getRecipesByAuthorId(userId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final recipes = snapshot.data ?? [];
          if (recipes.isEmpty) {
            return const Center(child: Text('No hay recetas para este usuario.'));
          }
          return ListView.builder(
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              final recipe = recipes[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: recipe.imageUrl.isNotEmpty
                      ? Image.network(recipe.imageUrl, width: 56, height: 56, fit: BoxFit.cover)
                      : null,
                  title: Text(recipe.title),
                  subtitle: Text(recipe.description),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${recipe.preparationTimeMinutes} min'),
                      Text(recipe.difficulty),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RecipeDetailScreen(recipe: recipe),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => RecipeFormScreen(authorId: userId),
            ),
          );
        },
        child: Icon(Icons.add),
        tooltip: 'Agregar receta',
      ),
    );
  }
} 