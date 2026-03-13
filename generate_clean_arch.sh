#!/bin/bash

set -e

cd /Users/angelminga/IdeaProjects/proyect_personal/clean_cursor

echo "📁 Creando estructura de carpetas..."

# Core
mkdir -p lib/core/error
mkdir -p lib/core/network
mkdir -p lib/core/storage
mkdir -p lib/core/usecase
mkdir -p lib/core/utils
mkdir -p lib/core/constants

# Features: Recipe
mkdir -p lib/features/recipe/data/datasources
mkdir -p lib/features/recipe/data/models
mkdir -p lib/features/recipe/data/repositories
mkdir -p lib/features/recipe/domain/entities
mkdir -p lib/features/recipe/domain/repositories
mkdir -p lib/features/recipe/domain/usecases
mkdir -p lib/features/recipe/presentation/providers
mkdir -p lib/features/recipe/presentation/screens
mkdir -p lib/features/recipe/presentation/widgets

# Features: User
mkdir -p lib/features/user/data/datasources
mkdir -p lib/features/user/data/models
mkdir -p lib/features/user/data/repositories
mkdir -p lib/features/user/domain/entities
mkdir -p lib/features/user/domain/repositories
mkdir -p lib/features/user/domain/usecases
mkdir -p lib/features/user/presentation/providers
mkdir -p lib/features/user/presentation/screens
mkdir -p lib/features/user/presentation/widgets

mkdir -p lib/routes

echo "✅ Carpetas creadas."

#####################
# CORE
#####################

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

#####################
# PROVIDERS GLOBALES
#####################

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

#####################
# SCREENS PRINCIPALES
#####################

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
        error: (e, _) => Center(child: Text('Error: $e')),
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
        error: (e, _) => Center(child: Text('Error: $e')),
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

#####################
# MAIN Y RUTAS
#####################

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
            body: Center(child: Text('No route defined for $settings.name'),
          ),
        );
    }
  }
}
EOF

echo "🎉 Proyecto Clean Architecture generado exitosamente con core, features, providers, screens, widgets, casos de uso, rutas y main." 