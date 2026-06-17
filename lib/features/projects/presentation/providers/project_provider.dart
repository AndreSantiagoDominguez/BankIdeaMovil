import 'package:flutter/material.dart';
import '../../domain/usecases/get_all_projects_usecase.dart';
import '../../domain/usecases/create_project_usecase.dart';
import '../../domain/usecases/update_project_usecase.dart';
import '../../domain/usecases/delete_project_usecase.dart';
import 'project_ui_state.dart';

/// Provider que actúa como ViewModel para proyectos
class ProjectProvider extends ChangeNotifier {
  final GetAllProjectsUseCase _getAllUseCase;
  final CreateProjectUseCase _createUseCase;
  final UpdateProjectUseCase _updateUseCase;
  final DeleteProjectUseCase _deleteUseCase;

  ProjectUIState _state = ProjectUIState();
  ProjectUIState get state => _state;

  ProjectProvider({
    required GetAllProjectsUseCase getAllProjectsUseCase,
    required CreateProjectUseCase createProjectUseCase,
    required UpdateProjectUseCase updateProjectUseCase,
    required DeleteProjectUseCase deleteProjectUseCase,
  })  : _getAllUseCase = getAllProjectsUseCase,
        _createUseCase = createProjectUseCase,
        _updateUseCase = updateProjectUseCase,
        _deleteUseCase = deleteProjectUseCase;

  /// Carga todos los proyectos del usuario
  Future<void> loadProjects(String userId) async {
    _state = _state.copyWith(status: ProjectStatus.loading);
    notifyListeners();
    try {
      final projects = await _getAllUseCase.execute(userId);
      _state = _state.copyWith(status: ProjectStatus.success, projects: projects);
    } catch (e) {
      _state = _state.copyWith(
        status: ProjectStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      notifyListeners();
    }
  }

  /// Cambia el filtro activo de la lista
  void setFilter(String filter) {
    _state = _state.copyWith(activeFilter: filter);
    notifyListeners();
  }

  /// Crea un nuevo proyecto
  Future<bool> createProject({required Map<String, dynamic> data}) async {
    _state = _state.copyWith(status: ProjectStatus.loading);
    notifyListeners();
    try {
      await _createUseCase.execute(data);
      await loadProjects(data['userId']);
      return true;
    } catch (e) {
      _state = _state.copyWith(
        status: ProjectStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      notifyListeners();
      return false;
    }
  }

  /// Actualiza un proyecto existente
  Future<bool> updateProject({required String id, required Map<String, dynamic> data, required String userId}) async {
    _state = _state.copyWith(status: ProjectStatus.loading);
    notifyListeners();
    try {
      await _updateUseCase.execute(id, data);
      await loadProjects(userId);
      return true;
    } catch (e) {
      _state = _state.copyWith(
        status: ProjectStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      notifyListeners();
      return false;
    }
  }

  /// Elimina un proyecto
  Future<bool> deleteProject(String id, String userId) async {
    try {
      await _deleteUseCase.execute(id);
      await loadProjects(userId);
      return true;
    } catch (e) {
      _state = _state.copyWith(
        status: ProjectStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      notifyListeners();
      return false;
    }
  }
}
