class RecipeHistory {
  final int? id;
  final String userId;
  final String recipeId;
  final DateTime date;
  final int calories;

  RecipeHistory({
    this.id,
    required this.userId,
    required this.recipeId,
    required this.date,
    required this.calories,
  });
} 