import '../../features/user/domain/entities/user.dart';

class NutritionResult {
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
  NutritionResult({required this.calories, required this.protein, required this.carbs, required this.fat});
}

class NutritionHelper {
  // Fórmulas simplificadas para ejemplo
  static NutritionResult calculate(User user) {
    // Harris-Benedict (hombres):
    // 66 + (13.7 x peso en kg) + (5 x altura en cm) - (6.8 x edad)
    // Harris-Benedict (mujeres):
    // 655 + (9.6 x peso en kg) + (1.8 x altura en cm) - (4.7 x edad)
    // Usamos la misma para todos por simplicidad
    final weight = user.weight ?? 70.0;
    final height = user.height ?? 170.0;
    final age = user.age ?? 30;
    double bmr = 66 + (13.7 * weight) + (5 * height) - (6.8 * age);
    double activity = 1.2;
    switch (user.activityLevel?.toLowerCase()) {
      case 'bajo':
        activity = 1.2;
        break;
      case 'moderado':
        activity = 1.55;
        break;
      case 'alto':
        activity = 1.725;
        break;
    }
    int calories = (bmr * activity).round();
    // Ajuste según objetivo
    switch (user.goal?.toLowerCase()) {
      case 'perder peso':
        calories = (calories * 0.8).round();
        break;
      case 'ganar músculo':
        calories = (calories * 1.1).round();
        break;
    }
    // Macronutrientes (ejemplo):
    // Proteína: 2g/kg, Grasas: 1g/kg, Carbs: resto
    int protein = (weight * 2).round();
    int fat = (weight * 1).round();
    int carbs = ((calories - (protein * 4 + fat * 9)) / 4).round();
    return NutritionResult(calories: calories, protein: protein, carbs: carbs, fat: fat);
  }
} 