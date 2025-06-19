import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../features/user/domain/entities/user.dart';
import '../../features/recipe/domain/entities/recipe.dart';
import 'dart:convert';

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

  //Para eliminar la base de datos al iniciar app
  static Future<void> deleteDatabaseFile() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app_database.db');
    await deleteDatabase(path);
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app_database.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        name TEXT,
        email TEXT,
        avatarUrl TEXT,
        age INTEGER,
        weight REAL,
        height REAL,
        activityLevel TEXT,
        goal TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE recipes (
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
      CREATE TABLE recipe_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId TEXT,
        recipeId TEXT,
        date TEXT,
        calories INTEGER
      )
    ''');

    // Insertar datos iniciales de usuarios
    final List<User> _users = [
      User(
        id: '1',
        name: 'John Doe',
        email: 'john.doe@example.com',
        avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
        age: 30,
        weight: 80.0,
        height: 180.0,
        activityLevel: 'Moderado',
        goal: 'Mantener',
      ),
      User(
        id: '2',
        name: 'Jane Smith',
        email: 'jane.smith@example.com',
        avatarUrl: 'https://randomuser.me/api/portraits/women/2.jpg',
        age: 25,
        weight: 60.0,
        height: 165.0,
        activityLevel: 'Alto',
        goal: 'Ganar músculo',
      ),
      User(
        id: '3',
        name: 'Michael Johnson',
        email: 'michael.johnson@example.com',
        avatarUrl: 'https://randomuser.me/api/portraits/men/3.jpg',
        age: 40,
        weight: 90.0,
        height: 175.0,
        activityLevel: 'Bajo',
        goal: 'Perder peso',
      ),
      User(
        id: '4',
        name: 'Emily Davis',
        email: 'emily.davis@example.com',
        avatarUrl: 'https://randomuser.me/api/portraits/women/4.jpg',
        age: 35,
        weight: 70.0,
        height: 170.0,
        activityLevel: 'Moderado',
        goal: 'Mantener',
      ),
    ];
    for (final user in _users) {
      await db.insert('users', {
        'id': user.id,
        'name': user.name,
        'email': user.email,
        'avatarUrl': user.avatarUrl,
        'age': user.age,
        'weight': user.weight,
        'height': user.height,
        'activityLevel': user.activityLevel,
        'goal': user.goal,
      });
    }

    // Insertar datos iniciales de recetas
    final List<Recipe> _recipes = [
      Recipe(
        id: '1',
        title: 'Spaghetti Carbonara',
        description: 'A classic Italian pasta dish with eggs, cheese, and pancetta.',
        ingredients: [
          '200g spaghetti',
          '100g pancetta or bacon, diced',
          '2 large eggs',
          '50g Pecorino Romano cheese, grated',
          '50g Parmesan cheese, grated',
          'Freshly ground black pepper',
          'Salt to taste'
        ],
        steps: [
          'Cook the spaghetti in salted water according to package instructions.',
          'While the pasta is cooking, fry the pancetta in a large pan until crispy.',
          'In a bowl, whisk together the eggs, grated cheeses, and black pepper.',
          'Drain the pasta, reserving some cooking water.',
          'Add the hot pasta to the pan with the pancetta, remove from heat.',
          'Quickly stir in the egg and cheese mixture, adding a splash of cooking water if needed.',
          'Serve immediately with extra grated cheese and black pepper.'
        ],
        imageUrl: 'https://i.pinimg.com/originals/f2/15/17/f21517c883a15e9f37cb4ec4d98e114a.png',
        preparationTimeMinutes: 25,
        difficulty: 'Medium',
        authorId: '1',
      ),
      Recipe(
        id: '2',
        title: 'Chicken Curry',
        description: 'A flavorful Indian-inspired curry with tender chicken pieces.',
        ingredients: [
          '500g chicken breast, diced',
          '1 onion, finely chopped',
          '3 garlic cloves, minced',
          '1 tbsp ginger, grated',
          '2 tbsp curry powder',
          '1 can (400ml) coconut milk',
          '1 tbsp vegetable oil',
          'Salt and pepper to taste',
          'Fresh cilantro for garnish'
        ],
        steps: [
          'Heat oil in a large pan over medium heat.',
          'Add onion and cook until softened.',
          'Add garlic and ginger, cook for another minute.',
          'Add curry powder and stir for 30 seconds.',
          'Add chicken pieces and cook until browned.',
          'Pour in coconut milk, bring to a simmer.',
          'Cook for 15-20 minutes until chicken is cooked through.',
          'Season with salt and pepper.',
          'Garnish with fresh cilantro and serve with rice.'
        ],
        imageUrl: 'https://i.pinimg.com/originals/f2/15/17/f21517c883a15e9f37cb4ec4d98e114a.png',
        preparationTimeMinutes: 40,
        difficulty: 'Easy',
        authorId: '2',
      ),
      Recipe(
        id: '3',
        title: 'Chocolate Cake',
        description: 'A rich and moist chocolate cake that\'s perfect for any occasion.',
        ingredients: [
          '200g all-purpose flour',
          '250g granulated sugar',
          '75g cocoa powder',
          '1 tsp baking powder',
          '1 tsp baking soda',
          '2 eggs',
          '250ml milk',
          '125ml vegetable oil',
          '2 tsp vanilla extract',
          '250ml boiling water'
        ],
        steps: [
          'Preheat oven to 180°C (350°F) and grease two 9-inch cake pans.',
          'In a large bowl, mix flour, sugar, cocoa powder, baking powder, and baking soda.',
          'Add eggs, milk, oil, and vanilla extract; beat for 2 minutes.',
          'Stir in boiling water (batter will be thin).',
          'Pour into prepared pans and bake for 30-35 minutes.',
          'Let cool in pans for 10 minutes, then remove to wire racks.',
          'Once completely cool, frost with your favorite chocolate frosting.'
        ],
        imageUrl: 'https://i.pinimg.com/originals/f2/15/17/f21517c883a15e9f37cb4ec4d98e114a.png',
        preparationTimeMinutes: 60,
        difficulty: 'Medium',
        authorId: '3',
      ),
      Recipe(
        id: '4',
        title: 'Greek Salad',
        description: 'A fresh and healthy Mediterranean salad with feta cheese and olives.',
        ingredients: [
          '1 cucumber, diced',
          '4 tomatoes, diced',
          '1 red onion, thinly sliced',
          '1 green bell pepper, diced',
          '200g feta cheese, cubed',
          '100g Kalamata olives',
          '2 tbsp extra virgin olive oil',
          '1 tbsp red wine vinegar',
          '1 tsp dried oregano',
          'Salt and pepper to taste'
        ],
        steps: [
          'Combine cucumber, tomatoes, onion, and bell pepper in a large bowl.',
          'Add olives and feta cheese.',
          'In a small bowl, whisk together olive oil, vinegar, oregano, salt, and pepper.',
          'Pour dressing over the salad and toss gently.',
          'Refrigerate for 30 minutes before serving for best flavor.'
        ],
        imageUrl: 'https://i.pinimg.com/originals/f2/15/17/f21517c883a15e9f37cb4ec4d98e114a.png',
        preparationTimeMinutes: 15,
        difficulty: 'Easy',
        authorId: '4',
      ),
    ];
    for (final recipe in _recipes) {
      await db.insert('recipes', {
        'id': recipe.id,
        'title': recipe.title,
        'description': recipe.description,
        'ingredients': jsonEncode(recipe.ingredients),
        'steps': jsonEncode(recipe.steps),
        'imageUrl': recipe.imageUrl,
        'preparationTimeMinutes': recipe.preparationTimeMinutes,
        'difficulty': recipe.difficulty,
        'authorId': recipe.authorId,
      });
    }
  }
} 