import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../providers/user_provider.dart';

class ProfileEditScreen extends ConsumerStatefulWidget {
  final User user;
  const ProfileEditScreen({required this.user, super.key});

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _ageController;
  late TextEditingController _weightController;
  late TextEditingController _heightController;
  String? _activityLevel;
  String? _goal;

  @override
  void initState() {
    super.initState();
    _ageController = TextEditingController(text: widget.user.age?.toString() ?? '');
    _weightController = TextEditingController(text: widget.user.weight?.toString() ?? '');
    _heightController = TextEditingController(text: widget.user.height?.toString() ?? '');
    _activityLevel = widget.user.activityLevel;
    _goal = widget.user.goal;
  }

  @override
  void dispose() {
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Editar perfil nutricional')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _ageController,
                decoration: InputDecoration(labelText: 'Edad'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              TextFormField(
                controller: _weightController,
                decoration: InputDecoration(labelText: 'Peso (kg)'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              TextFormField(
                controller: _heightController,
                decoration: InputDecoration(labelText: 'Altura (cm)'),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              DropdownButtonFormField<String>(
                value: _activityLevel,
                decoration: InputDecoration(labelText: 'Nivel de actividad física'),
                items: const [
                  DropdownMenuItem(value: 'Bajo', child: Text('Bajo')),
                  DropdownMenuItem(value: 'Moderado', child: Text('Moderado')),
                  DropdownMenuItem(value: 'Alto', child: Text('Alto')),
                ],
                onChanged: (value) => setState(() => _activityLevel = value),
                validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              DropdownButtonFormField<String>(
                value: _goal,
                decoration: InputDecoration(labelText: 'Objetivo'),
                items: const [
                  DropdownMenuItem(value: 'Perder peso', child: Text('Perder peso')),
                  DropdownMenuItem(value: 'Ganar músculo', child: Text('Ganar músculo')),
                  DropdownMenuItem(value: 'Mantener', child: Text('Mantener')),
                ],
                onChanged: (value) => setState(() => _goal = value),
                validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final repo = ref.read(userRepositoryProvider);
                    final updatedUser = User(
                      id: widget.user.id,
                      name: widget.user.name,
                      email: widget.user.email,
                      avatarUrl: widget.user.avatarUrl,
                      age: int.tryParse(_ageController.text),
                      weight: double.tryParse(_weightController.text),
                      height: double.tryParse(_heightController.text),
                      activityLevel: _activityLevel,
                      goal: _goal,
                    );
                    await repo.updateUser(updatedUser);
                    ref.refresh(usersProvider);
                    Navigator.pop(context);
                  }
                },
                child: Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 