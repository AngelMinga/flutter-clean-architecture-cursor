import 'package:flutter/material.dart';
import '../../domain/entities/recipe.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailScreen({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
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
          ],
        ),
      ),
    );
  }
} 