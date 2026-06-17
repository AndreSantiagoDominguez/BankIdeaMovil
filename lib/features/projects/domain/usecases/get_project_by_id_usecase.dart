import '../entities/project.dart';
import '../repositories/project_repository.dart';

/// Caso de uso para obtener un proyecto por su ID
class GetProjectByIdUseCase {
  final ProjectRepository _repository;
  GetProjectByIdUseCase(this._repository);

  Future<Project> execute(String id) {
    return _repository.getProjectById(id);
  }
}
