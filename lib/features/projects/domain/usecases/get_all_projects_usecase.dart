import '../entities/project.dart';
import '../repositories/project_repository.dart';

/// Caso de uso para obtener todos los proyectos de un usuario
class GetAllProjectsUseCase {
  final ProjectRepository _repository;
  GetAllProjectsUseCase(this._repository);

  Future<List<Project>> execute(String userId) {
    return _repository.getAllProjects(userId);
  }
}
