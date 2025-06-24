import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/storage/database_helper.dart';
import 'features/user/presentation/screens/user_screen.dart';
import 'features/recipe/presentation/screens/recipe_screen.dart';
import 'features/user/presentation/screens/profile_screen.dart';
import 'features/user/presentation/providers/user_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async{
  //await DatabaseHelper.deleteDatabaseFile();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Clean Cursor',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    UserScreen(),
    RecipeScreen(),
    ProfileScreen(),
  ];

  final List<String> _titles = [
    'Usuarios',
    'Recetas',
    'Perfil nutricional',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      Navigator.pop(context); // Cierra el Drawer
    });
  }

  @override
  Widget build(BuildContext context) {
    final usersAsync = ref.watch(usersProvider);
    final activeUserId = ref.watch(activeUserIdProvider);
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Menú', style: TextStyle(color: Colors.white, fontSize: 24)),
                  usersAsync.when(
                    data: (users) => users.isEmpty
                        ? const SizedBox.shrink()
                        : DropdownButton<String>(
                            value: activeUserId ?? users.first.id,
                            dropdownColor: Colors.white,
                            items: users
                                .map((u) => DropdownMenuItem(
                                      value: u.id,
                                      child: Text(u.name, style: const TextStyle(color: Colors.black)),
                                    ))
                                .toList(),
                            onChanged: (id) {
                              ref.read(activeUserIdProvider.notifier).state = id;
                            },
                          ),
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Usuarios'),
              selected: _selectedIndex == 0,
              onTap: () => _onItemTapped(0),
            ),
            ListTile(
              leading: const Icon(Icons.restaurant_menu),
              title: const Text('Recetas'),
              selected: _selectedIndex == 1,
              onTap: () => _onItemTapped(1),
            ),
            ListTile(
              leading: const Icon(Icons.health_and_safety),
              title: const Text('Perfil nutricional'),
              selected: _selectedIndex == 2,
              onTap: () => _onItemTapped(2),
            ),
          ],
        ),
      ),
      body: _screens[_selectedIndex],
    );
  }
}
