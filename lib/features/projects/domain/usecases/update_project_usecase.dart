import '../entities/project.dart';
import '../repositories/project_repository.dart';

/// Caso de uso para actualizar un proyecto existente
class UpdateProjectUseCase {
  final ProjectRepository _repository;
  UpdateProjectUseCase(this._repository);

  Future<Project> execute(String id, Map<String, dynamic> data) {
    return _repository.updateProject(id, data);
  }
}
