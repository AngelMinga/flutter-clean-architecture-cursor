class User {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final int? age;
  final double? weight;
  final double? height;
  final String? activityLevel; // Ejemplo: 'Bajo', 'Moderado', 'Alto'
  final String? goal; // Ejemplo: 'Perder peso', 'Ganar músculo', 'Mantener'

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    this.age,
    this.weight,
    this.height,
    this.activityLevel,
    this.goal,
  });
} 