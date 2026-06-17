import '../entities/project.dart';
import '../repositories/project_repository.dart';

/// Caso de uso para crear un nuevo proyecto
class CreateProjectUseCase {
  final ProjectRepository _repository;
  CreateProjectUseCase(this._repository);

  Future<Project> execute(Map<String, dynamic> data) {
    return _repository.createProject(data);
  }
}
