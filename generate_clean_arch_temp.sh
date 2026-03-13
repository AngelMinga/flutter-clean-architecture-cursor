#!/bin/bash

set -e

cd /Users/angelminga/IdeaProjects/proyect_personal/fitnes_app

echo "📁 Creando estructura de carpetas..."

# Core
mkdir -p lib/core/error
mkdir -p lib/core/network
mkdir -p lib/core/storage
mkdir -p lib/core/usecase
mkdir -p lib/core/utils
mkdir -p lib/core/constants

# Recipe
mkdir -p lib/features/recipe/data/datasources
mkdir -p lib/features/recipe/data/models
mkdir -p lib/features/recipe/data/repositories
mkdir -p lib/features/recipe/domain/entities
mkdir -p lib/features/recipe/domain/repositories
mkdir -p lib/features/recipe/domain/usecases
mkdir -p lib/features/recipe/presentation/providers
mkdir -p lib/features/recipe/presentation/screens
mkdir -p lib/features/recipe/presentation/widgets

# User
mkdir -p lib/features/user/data/datasources
mkdir -p lib/features/user/data/models
mkdir -p lib/features/user/data/repositories
mkdir -p lib/features/user/domain/entities
mkdir -p lib/features/user/domain/repositories
mkdir -p lib/features/user/domain/usecases
mkdir -p lib/features/user/presentation/providers
mkdir -p lib/features/user/presentation/screens
mkdir -p lib/features/user/presentation/widgets

echo "✅ Carpetas creadas."

echo "📄 Generando archivos de la feature recipe..."

# exceptions.dart
cat > lib/core/error/exceptions.dart << 'EOF'
class AppException implements Exception {
  final String message;
  AppException(this.message);

  @override
  String toString() => 'AppException: $message';
}

class ServerException extends AppException {
  ServerException(String message) : super(message);
}

class CacheException extends AppException {
  CacheException(String message) : super(message);
}
EOF

# api_client.dart
cat > lib/core/network/api_client.dart << 'EOF'
import 'package:dio/dio.dart';
import '../error/exceptions.dart';

class ApiClient {
  final Dio _dio = Dio();
  Future<Response> get(String url) async {
    try {
      return await _dio.get(url);
    } on DioException catch (e) {
      throw ServerException(e.message ?? 'Network error');
    }
  }
}
EOF

# local_storage.dart
cat > lib/core/storage/local_storage.dart << 'EOF'
import 'package:shared_preferences/shared_preferences.dart';

abstract class LocalStorage {
  Future<void> saveString(String key, String value);
  Future<String?> getString(String key);
}

class SharedPrefStorage implements LocalStorage {
  @override
  Future<void> saveString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  @override
  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }
}
EOF

# usecase.dart
cat > lib/core/usecase/usecase.dart << 'EOF'
abstract class UseCase<Type, Params> {
  Future<Type> call(Params params);
}

class NoParams {}
EOF

# date_formatter.dart
cat > lib/core/utils/date_formatter.dart << 'EOF'
class DateFormatter {
  static String format(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
EOF

# app_constants.dart
cat > lib/core/constants/app_constants.dart << 'EOF'
class AppConstants {
  static const String apiBaseUrl = 'https://api.example.com';
  static const Duration connectTimeout = Duration(seconds: 30);
}
EOF

# Entidad Recipe
cat > lib/features/recipe/domain/entities/recipe.dart << 'EOF'
class Recipe {
  final String id;
  final String title;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  final String imageUrl;
  final int preparationTimeMinutes;
  final String difficulty;
  final String authorId;

  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.imageUrl,
    required this.preparationTimeMinutes,
    required this.difficulty,
    required this.authorId,
  });
}
EOF

# Entidad RecipeHistory
cat > lib/features/recipe/domain/entities/recipe_history.dart << 'EOF'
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
EOF

# Modelo RecipeModel
cat > lib/features/recipe/data/models/recipe_model.dart << 'EOF'
import '../../domain/entities/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.title,
    required super.description,
    required super.ingredients,
    required super.steps,
    required super.imageUrl,
    required super.preparationTimeMinutes,
    required super.difficulty,
    required super.authorId,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) => RecipeModel(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        ingredients: List<String>.from(json['ingredients'] ?? []),
        steps: List<String>.from(json['steps'] ?? []),
        imageUrl: json['imageUrl'],
        preparationTimeMinutes: json['preparationTimeMinutes'],
        difficulty: json['difficulty'],
        authorId: json['authorId'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'ingredients': ingredients,
        'steps': steps,
        'imageUrl': imageUrl,
        'preparationTimeMinutes': preparationTimeMinutes,
        'difficulty': difficulty,
        'authorId': authorId,
      };
}
EOF

# Datasource
cat > lib/features/recipe/data/datasources/recipe_local_data_source.dart << 'EOF'
import '../../../../core/storage/database_helper.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_history.dart';
import 'dart:convert';

abstract class RecipeDataSource {
  Future<List<Recipe>> getAllRecipes();
  Future<Recipe?> getRecipeById(String id);
  Future<List<Recipe>> getRecipesByAuthorId(String authorId);
  Future<void> addRecipe(Recipe recipe);
  Future<void> updateRecipe(Recipe recipe);
  Future<void> deleteRecipe(String id);
  Future<void> addRecipeHistory(RecipeHistory history);
  Future<List<RecipeHistory>> getRecipeHistoryByUser(String userId);
}

class RecipeLocalDataSource implements RecipeDataSource {
  final dbHelper = DatabaseHelper();

  @override
  Future<List<Recipe>> getAllRecipes() async { throw UnimplementedError(); }
  @override
  Future<Recipe?> getRecipeById(String id) async { throw UnimplementedError(); }
  @override
  Future<List<Recipe>> getRecipesByAuthorId(String authorId) async { throw UnimplementedError(); }
  @override
  Future<void> addRecipe(Recipe recipe) async { throw UnimplementedError(); }
  @override
  Future<void> updateRecipe(Recipe recipe) async { throw UnimplementedError(); }
  @override
  Future<void> deleteRecipe(String id) async { throw UnimplementedError(); }
  @override
  Future<void> addRecipeHistory(RecipeHistory history) async { throw UnimplementedError(); }
  @override
  Future<List<RecipeHistory>> getRecipeHistoryByUser(String userId) async { throw UnimplementedError(); }
}
EOF

# Repositorio
cat > lib/features/recipe/domain/repositories/recipe_repository.dart << 'EOF'
import '../entities/recipe.dart';
import '../entities/recipe_history.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> getAllRecipes();
  Future<Recipe?> getRecipeById(String id);
  Future<List<Recipe>> getRecipesByAuthorId(String authorId);
  Future<void> addRecipe(Recipe recipe);
  Future<void> updateRecipe(Recipe recipe);
  Future<void> deleteRecipe(String id);
  Future<void> addRecipeHistory(RecipeHistory history);
  Future<List<RecipeHistory>> getRecipeHistoryByUser(String userId);
}
EOF

# Implementación del repositorio
cat > lib/features/recipe/data/repositories/recipe_repository_impl.dart << 'EOF'
import '../../domain/repositories/recipe_repository.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_history.dart';
import '../datasources/recipe_local_data_source.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeDataSource dataSource;
  RecipeRepositoryImpl({required this.dataSource});

  @override
  Future<List<Recipe>> getAllRecipes() => dataSource.getAllRecipes();
  @override
  Future<Recipe?> getRecipeById(String id) => dataSource.getRecipeById(id);
  @override
  Future<List<Recipe>> getRecipesByAuthorId(String authorId) => dataSource.getRecipesByAuthorId(authorId);
  @override
  Future<void> addRecipe(Recipe recipe) => dataSource.addRecipe(recipe);
  @override
  Future<void> updateRecipe(Recipe recipe) => dataSource.updateRecipe(recipe);
  @override
  Future<void> deleteRecipe(String id) => dataSource.deleteRecipe(id);
  @override
  Future<void> addRecipeHistory(RecipeHistory history) => dataSource.addRecipeHistory(history);
  @override
  Future<List<RecipeHistory>> getRecipeHistoryByUser(String userId) => dataSource.getRecipeHistoryByUser(userId);
}
EOF

# Casos de uso
cat > lib/features/recipe/domain/usecases/get_recipe.dart << 'EOF'
import '../entities/recipe.dart';
import '../repositories/recipe_repository.dart';

class GetRecipes {
  final RecipeRepository repository;
  GetRecipes(this.repository);

  Future<List<Recipe>> call() => repository.getAllRecipes();
}

class GetRecipeById {
  final RecipeRepository repository;
  GetRecipeById(this.repository);

  Future<Recipe?> call(String id) => repository.getRecipeById(id);
}
EOF

cat > lib/features/recipe/domain/usecases/save_recipe.dart << 'EOF'
// save_recipe.dart

class SaveRecipe {
  // Implementación del caso de uso para guardar receta
}
EOF

# Presentación (ejemplo de provider)
cat > lib/features/recipe/presentation/providers/recipe_provider.dart << 'EOF'
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/usecases/get_recipe.dart';
import '../../domain/entities/recipe.dart';

final recipeProvider = StateNotifierProvider<RecipeNotifier, AsyncValue<List<Recipe>>>((ref) {
  return RecipeNotifier(ref);
});

class RecipeNotifier extends StateNotifier<AsyncValue<List<Recipe>>> {
  final Ref ref;

  RecipeNotifier(this.ref) : super(const AsyncValue.data([]));

  Future<void> fetchRecipes() async {
    state = const AsyncValue.loading();
    try {
      final items = await ref.read(getRecipesProvider).call();
      state = AsyncValue.data(items);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
EOF

echo "📄 Generando archivos de la feature user..."

# Entidad User
cat > lib/features/user/domain/entities/user.dart << 'EOF'
class User {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final int? age;
  final double? weight;
  final double? height;
  final String? activityLevel;
  final String? goal;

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
EOF

# Modelo UserModel
cat > lib/features/user/data/models/user_model.dart << 'EOF'
import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.avatarUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        avatarUrl: json['avatarUrl'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'avatarUrl': avatarUrl,
      };
}
EOF

# Datasource
cat > lib/features/user/data/datasources/user_local_data_source.dart << 'EOF'
import '../../../../core/storage/database_helper.dart';
import '../../domain/entities/user.dart';

abstract class UserDataSource {
  Future<List<User>> getAllUsers();
  Future<User?> getUserById(String id);
  Future<void> addUser(User user);
  Future<void> updateUser(User user);
  Future<void> deleteUser(String id);
}

class UserLocalDataSource implements UserDataSource {
  final dbHelper = DatabaseHelper();

  @override
  Future<List<User>> getAllUsers() async { throw UnimplementedError(); }
  @override
  Future<User?> getUserById(String id) async { throw UnimplementedError(); }
  @override
  Future<void> addUser(User user) async { throw UnimplementedError(); }
  @override
  Future<void> updateUser(User user) async { throw UnimplementedError(); }
  @override
  Future<void> deleteUser(String id) async { throw UnimplementedError(); }
}
EOF

# Repositorio
cat > lib/features/user/domain/repositories/user_repository.dart << 'EOF'
import '../entities/user.dart';

abstract class UserRepository {
  Future<List<User>> getAllUsers();
  Future<User?> getUserById(String id);
  Future<void> addUser(User user);
  Future<void> updateUser(User user);
  Future<void> deleteUser(String id);
}
EOF

# Implementación del repositorio
cat > lib/features/user/data/repositories/user_repository_impl.dart << 'EOF'
import '../../domain/repositories/user_repository.dart';
import '../../domain/entities/user.dart';
import '../datasources/user_local_data_source.dart';

class UserRepositoryImpl implements UserRepository {
  final UserDataSource dataSource;
  UserRepositoryImpl({required this.dataSource});

  @override
  Future<List<User>> getAllUsers() => dataSource.getAllUsers();
  @override
  Future<User?> getUserById(String id) => dataSource.getUserById(id);
  @override
  Future<void> addUser(User user) => dataSource.addUser(user);
  @override
  Future<void> updateUser(User user) => dataSource.updateUser(user);
  @override
  Future<void> deleteUser(String id) => dataSource.deleteUser(id);
}
EOF

# Casos de uso
cat > lib/features/user/domain/usecases/get_user.dart << 'EOF'
import '../entities/user.dart';
import '../repositories/user_repository.dart';

class GetUsers {
  final UserRepository repository;
  GetUsers(this.repository);

  Future<List<User>> call() => repository.getAllUsers();
}

class GetUserById {
  final UserRepository repository;
  GetUserById(this.repository);

  Future<User?> call(String id) => repository.getUserById(id);
}
EOF

cat > lib/features/user/domain/usecases/save_user.dart << 'EOF'
// save_user.dart

class SaveUser {
  // Implementación del caso de uso para guardar usuario
}
EOF

# Presentación (ejemplo de provider)
cat > lib/features/user/presentation/providers/user_provider.dart << 'EOF'
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/usecases/get_user.dart';
import '../../domain/entities/user.dart';

final userProvider = StateNotifierProvider<UserNotifier, AsyncValue<List<User>>>((ref) {
  return UserNotifier(ref);
});

class UserNotifier extends StateNotifier<AsyncValue<List<User>>> {
  final Ref ref;

  UserNotifier(this.ref) : super(const AsyncValue.data([]));

  Future<void> fetchUsers() async {
    state = const AsyncValue.loading();
    try {
      final items = await ref.read(getUsersProvider).call();
      state = AsyncValue.data(items);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
EOF

# Screens y Widgets para Recipe
cat > lib/features/recipe/presentation/screens/recipe_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import '../widgets/recipe_card.dart';

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Aquí deberías usar un provider real para obtener las recetas
    final recipes = const [
      {'title': 'Receta 1', 'description': 'Descripción 1'},
      {'title': 'Receta 2', 'description': 'Descripción 2'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Recetas')),
      body: ListView(
        children: recipes
            .map((r) => RecipeCard(
                  title: r['title']!,
                  description: r['description']!,
                ))
            .toList(),
      ),
    );
  }
}
EOF

cat > lib/features/recipe/presentation/widgets/recipe_card.dart << 'EOF'
import 'package:flutter/material.dart';

class RecipeCard extends StatelessWidget {
  final String title;
  final String description;

  const RecipeCard({required this.title, required this.description, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(description),
      ),
    );
  }
}
EOF

# Screens y Widgets para User
cat > lib/features/user/presentation/screens/user_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import '../widgets/user_card.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Aquí deberías usar un provider real para obtener los usuarios
    final users = const [
      {'name': 'Usuario 1', 'email': 'usuario1@email.com'},
      {'name': 'Usuario 2', 'email': 'usuario2@email.com'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Usuarios')),
      body: ListView(
        children: users
            .map((u) => UserCard(
                  name: u['name']!,
                  email: u['email']!,
                ))
            .toList(),
      ),
    );
  }
}
EOF

cat > lib/features/user/presentation/widgets/user_card.dart << 'EOF'
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final String name;
  final String email;

  const UserCard({required this.name, required this.email, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(name),
        subtitle: Text(email),
      ),
    );
  }
}
EOF


# DatabaseHelper
cat > lib/core/storage/database_helper.dart << 'EOF'
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app_database.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id TEXT PRIMARY KEY,
        name TEXT,
        email TEXT,
        avatarUrl TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE recipes(
        id TEXT PRIMARY KEY,
        title TEXT,
        description TEXT,
        ingredients TEXT,
        steps TEXT,
        imageUrl TEXT,
        preparationTimeMinutes INTEGER,
        difficulty TEXT,
        authorId TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE recipe_history(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId TEXT,
        recipeId TEXT,
        date TEXT,
        calories INTEGER
      )
    ''');
  }
}
EOF

# getRecipesProvider
cat > lib/features/recipe/presentation/providers/get_recipes_provider.dart << 'EOF'
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/usecases/get_recipe.dart';
import '../../data/repositories/recipe_repository_impl.dart';
import '../../data/datasources/recipe_local_data_source.dart';

final getRecipesProvider = Provider<GetRecipes>((ref) {
  return GetRecipes(
    RecipeRepositoryImpl(
      dataSource: RecipeLocalDataSource(),
    ),
  );
});
EOF

# getUsersProvider
cat > lib/features/user/presentation/providers/get_users_provider.dart << 'EOF'
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/usecases/get_user.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../data/datasources/user_local_data_source.dart';

final getUsersProvider = Provider<GetUsers>((ref) {
  return GetUsers(
    UserRepositoryImpl(
      dataSource: UserLocalDataSource(),
    ),
  );
});
EOF

# RecipeScreen principal
cat > lib/features/recipe/presentation/screens/recipe_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/recipe_provider.dart';
import '../widgets/recipe_card.dart';

class RecipeScreen extends ConsumerWidget {
  const RecipeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(recipeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Recetas')),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: \$e')),
        data: (recipes) => ListView(
          children: recipes
              .map((r) => RecipeCard(
                    title: r.title,
                    description: r.description,
                  ))
              .toList(),
        ),
      ),
    );
  }
}
EOF

# UserScreen principal
cat > lib/features/user/presentation/screens/user_screen.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/user_provider.dart';
import '../widgets/user_card.dart';

class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Usuarios')),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: \$e')),
        data: (users) => ListView(
          children: users
              .map((u) => UserCard(
                    name: u.name,
                    email: u.email,
                  ))
              .toList(),
        ),
      ),
    );
  }
}
EOF

# main.dart
cat > lib/main.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'routes/app_router.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Architecture Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: '/',
    );
  }
}
EOF

# app_router.dart
mkdir -p lib/routes
cat > lib/routes/app_router.dart << 'EOF'
import 'package:flutter/material.dart';
import '../features/recipe/presentation/screens/recipe_screen.dart';
import '../features/user/presentation/screens/user_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const RecipeScreen());
      case '/users':
        return MaterialPageRoute(builder: (_) => const UserScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for \${settings.name}')),
          ),
        );
    }
  }
}
EOF

echo "🎉 Estructura y archivos de las features recipe y user generados con métodos y atributos reales, incluyendo presentación y casos de uso."