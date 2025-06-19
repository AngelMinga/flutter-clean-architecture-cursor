import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/recipe.dart';
import '../providers/recipe_provider.dart';

class RecipeFormScreen extends ConsumerStatefulWidget {
  final Recipe? recipe;
  final String? authorId;
  const RecipeFormScreen({this.recipe, this.authorId, super.key});

  @override
  ConsumerState<RecipeFormScreen> createState() => _RecipeFormScreenState();
}

class _RecipeFormScreenState extends ConsumerState<RecipeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _ingredientsController;
  late TextEditingController _stepsController;
  late TextEditingController _imageUrlController;
  late TextEditingController _prepTimeController;
  late TextEditingController _difficultyController;
  late TextEditingController _authorIdController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.recipe?.title ?? '');
    _descriptionController = TextEditingController(text: widget.recipe?.description ?? '');
    _ingredientsController = TextEditingController(text: widget.recipe?.ingredients.join(', ') ?? '');
    _stepsController = TextEditingController(text: widget.recipe?.steps.join(', ') ?? '');
    _imageUrlController = TextEditingController(text: widget.recipe?.imageUrl ?? '');
    _prepTimeController = TextEditingController(text: widget.recipe?.preparationTimeMinutes.toString() ?? '');
    _difficultyController = TextEditingController(text: widget.recipe?.difficulty ?? '');
    _authorIdController = TextEditingController(text: widget.recipe?.authorId ?? widget.authorId ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _ingredientsController.dispose();
    _stepsController.dispose();
    _imageUrlController.dispose();
    _prepTimeController.dispose();
    _difficultyController.dispose();
    _authorIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe == null ? 'Agregar receta' : 'Editar receta')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: InputDecoration(labelText: 'Título'),
                  validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
                ),
                TextFormField(
                  controller: _descriptionController,
                  decoration: InputDecoration(labelText: 'Descripción'),
                  validator: (value) => value == null || value.isEmpty ? 'Campo requerido' : null,
                ),
                TextFormField(
                  controller: _ingredientsController,
                  decoration: InputDecoration(labelText: 'Ingredientes (separados por coma)'),
                ),
                TextFormField(
                  controller: _stepsController,
                  decoration: InputDecoration(labelText: 'Pasos (separados por coma)'),
                ),
                TextFormField(
                  controller: _imageUrlController,
                  decoration: InputDecoration(labelText: 'URL de imagen'),
                ),
                TextFormField(
                  controller: _prepTimeController,
                  decoration: InputDecoration(labelText: 'Tiempo de preparación (minutos)'),
                  keyboardType: TextInputType.number,
                ),
                TextFormField(
                  controller: _difficultyController,
                  decoration: InputDecoration(labelText: 'Dificultad'),
                ),
                TextFormField(
                  controller: _authorIdController,
                  decoration: InputDecoration(labelText: 'ID de autor'),
                  readOnly: widget.authorId != null,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final repo = ref.read(recipeRepositoryProvider);
                      final recipe = Recipe(
                        id: widget.recipe?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                        title: _titleController.text,
                        description: _descriptionController.text,
                        ingredients: _ingredientsController.text.split(',').map((e) => e.trim()).toList(),
                        steps: _stepsController.text.split(',').map((e) => e.trim()).toList(),
                        imageUrl: _imageUrlController.text,
                        preparationTimeMinutes: int.tryParse(_prepTimeController.text) ?? 0,
                        difficulty: _difficultyController.text,
                        authorId: _authorIdController.text,
                      );
                      if (widget.recipe == null) {
                        await repo.addRecipe(recipe);
                      } else {
                        await repo.updateRecipe(recipe);
                      }
                      ref.refresh(recipesProvider);
                      Navigator.pop(context);
                    }
                  },
                  child: Text(widget.recipe == null ? 'Crear' : 'Actualizar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 