import 'package:flutter/material.dart';
import '../../domain/entities/project.dart';
import '../widgets/project_form.dart';

/// Función helper para abrir el formulario de proyecto como BottomSheet
void showProjectFormSheet(BuildContext context, {Project? project}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => ProjectForm(
      title: project != null ? 'Editar proyecto' : 'Nuevo proyecto',
      project: project,
    ),
  );
}
