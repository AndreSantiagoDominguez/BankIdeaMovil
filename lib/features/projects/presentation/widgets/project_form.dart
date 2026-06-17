import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/project.dart';
import '../providers/project_provider.dart';
import '../../../../core/di/dependencies.dart';

/// Tecnologías predefinidas para selección rápida
const List<String> predefinedStack = [
  'Flutter', 'Dart', 'Kotlin', 'Swift', 'React Native',
  'NestJS', 'FastAPI', 'Go', 'Flask', 'Django', 'Express',
  'React', 'Vue', 'Next.js', 'PostgreSQL', 'MongoDB',
  'Firebase', 'Docker', 'AWS', 'Supabase',
];

/// BottomSheet para crear o editar un proyecto
/// Si recibe un Project → modo editar, si no → modo crear
class ProjectForm extends StatefulWidget {
  final String title;
  final Project? project;

  const ProjectForm({super.key, required this.title, this.project});

  @override
  State<ProjectForm> createState() => _ProjectFormState();
}

class _ProjectFormState extends State<ProjectForm> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;

  // Paso 1
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descriptionCtrl;
  late String _type;
  late String _priority;
  late String _status;
  late final TextEditingController _dateCtrl;

  // Paso 2
  late List<String> _selectedStack;
  late final TextEditingController _customTechCtrl;
  late final TextEditingController _githubCtrl;
  late final TextEditingController _figmaCtrl;
  late final TextEditingController _deployCtrl;

  bool get _isEditing => widget.project != null;

  @override
  void initState() {
    super.initState();
    final p = widget.project;
    _titleCtrl = TextEditingController(text: p?.title ?? '');
    _descriptionCtrl = TextEditingController(text: p?.description ?? '');
    _type = p?.type ?? 'Other';
    _priority = p?.priority ?? 'Media';
    _status = p?.status ?? 'Idea';
    _dateCtrl = TextEditingController(text: p?.estimatedDate ?? '');
    _selectedStack = p != null ? List<String>.from(p.stack) : [];
    _customTechCtrl = TextEditingController();
    _githubCtrl = TextEditingController(text: p?.githubUrl ?? '');
    _figmaCtrl = TextEditingController(text: p?.figmaUrl ?? '');
    _deployCtrl = TextEditingController(text: p?.deployUrl ?? '');
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descriptionCtrl.dispose();
    _dateCtrl.dispose();
    _customTechCtrl.dispose();
    _githubCtrl.dispose();
    _figmaCtrl.dispose();
    _deployCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Header con botón atrás y título
              Row(
                children: [
                  if (_currentStep > 0)
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => setState(() => _currentStep = 0),
                    ),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      textAlign: _currentStep > 0 ? TextAlign.start : TextAlign.center,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Barra de progreso
              _buildStepBar(colorScheme),
              const SizedBox(height: 20),
              // Contenido según paso
              Form(
                key: _formKey,
                child: _currentStep == 0 ? _buildStep1(colorScheme) : _buildStep2(colorScheme),
              ),
              const SizedBox(height: 20),
              // Botón de acción
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: _currentStep == 0 ? _goToStep2 : _submit,
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                  ),
                  child: Text(_currentStep == 0 ? 'Siguiente' : 'Guardar'),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  /// Barra de progreso entre pasos
  Widget _buildStepBar(ColorScheme colorScheme) {
    return Row(
      children: [
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 4,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(4)),
            ),
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 4,
            decoration: BoxDecoration(
              color: _currentStep >= 1 ? colorScheme.primary : colorScheme.outlineVariant,
              borderRadius: const BorderRadius.horizontal(right: Radius.circular(4)),
            ),
          ),
        ),
      ],
    );
  }

  /// Paso 1: Información básica
  Widget _buildStep1(ColorScheme colorScheme) {
    return Column(
      children: [
        TextFormField(
          controller: _titleCtrl,
          decoration: InputDecoration(
            labelText: 'Título *',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          validator: (v) => (v == null || v.isEmpty) ? 'El título es obligatorio' : null,
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: _descriptionCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: 'Descripción',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          value: _type,
          decoration: InputDecoration(
            labelText: 'Tipo',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          items: ['Mobile', 'Web', 'Backend', 'CLI', 'Game', 'Other']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) => setState(() => _type = v!),
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          value: _priority,
          decoration: InputDecoration(
            labelText: 'Prioridad',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          items: ['Alta', 'Media', 'Baja']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) => setState(() => _priority = v!),
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          value: _status,
          decoration: InputDecoration(
            labelText: 'Estado',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          items: ['Idea', 'Planeado', 'En progreso', 'Completado', 'Abandonado']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) => setState(() => _status = v!),
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: _dateCtrl,
          readOnly: true,
          decoration: InputDecoration(
            labelText: 'Fecha estimada',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            suffixIcon: const Icon(Icons.calendar_today),
          ),
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
            );
            if (date != null) {
              _dateCtrl.text = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
            }
          },
        ),
      ],
    );
  }

  /// Paso 2: Stack tecnológico y enlaces
  Widget _buildStep2(ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Stack tecnológico', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: predefinedStack.map((tech) {
            final selected = _selectedStack.contains(tech);
            return FilterChip(
              label: Text(tech),
              selected: selected,
              selectedColor: colorScheme.primaryContainer,
              onSelected: (val) {
                setState(() {
                  if (val) {
                    _selectedStack.add(tech);
                  } else {
                    _selectedStack.remove(tech);
                  }
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _customTechCtrl,
                decoration: InputDecoration(
                  hintText: 'Agregar tecnología',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: Icon(Icons.add_circle_outline, color: colorScheme.primary),
              onPressed: () {
                final text = _customTechCtrl.text.trim();
                if (text.isNotEmpty && !_selectedStack.contains(text)) {
                  setState(() {
                    _selectedStack.add(text);
                    _customTechCtrl.clear();
                  });
                }
              },
            ),
          ],
        ),
        if (_selectedStack.where((t) => !predefinedStack.contains(t)).isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: _selectedStack
                .where((t) => !predefinedStack.contains(t))
                .map((tech) => Chip(
                      label: Text(tech),
                      onDeleted: () => setState(() => _selectedStack.remove(tech)),
                    ))
                .toList(),
          ),
        ],
        const SizedBox(height: 16),
        TextFormField(
          controller: _githubCtrl,
          decoration: InputDecoration(
            labelText: 'GitHub URL',
            prefixIcon: const Icon(Icons.code),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: _figmaCtrl,
          decoration: InputDecoration(
            labelText: 'Figma URL',
            prefixIcon: const Icon(Icons.design_services),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          keyboardType: TextInputType.url,
        ),
        const SizedBox(height: 14),
        TextFormField(
          controller: _deployCtrl,
          decoration: InputDecoration(
            labelText: 'Deploy URL',
            prefixIcon: const Icon(Icons.rocket_launch),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          keyboardType: TextInputType.url,
        ),
      ],
    );
  }

  void _goToStep2() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _currentStep = 1);
    }
  }

  Future<void> _submit() async {
    final userId = DI.authLocalDataSource.getUserId() ?? '';
    final provider = context.read<ProjectProvider>();

    final data = {
      'userId': userId,
      'title': _titleCtrl.text.trim(),
      'description': _descriptionCtrl.text.trim(),
      'type': _type,
      'status': _status,
      'priority': _priority,
      'stack': _selectedStack,
      'githubUrl': _githubCtrl.text.trim(),
      'figmaUrl': _figmaCtrl.text.trim(),
      'deployUrl': _deployCtrl.text.trim(),
      'estimatedDate': _dateCtrl.text.trim().isEmpty ? null : _dateCtrl.text.trim(),
    };

    bool success;
    if (_isEditing) {
      success = await provider.updateProject(
        id: widget.project!.id!,
        data: data,
        userId: userId,
      );
    } else {
      success = await provider.createProject(data: data);
    }

    if (success && mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditing ? 'Proyecto actualizado' : 'Proyecto creado'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
  }
}
