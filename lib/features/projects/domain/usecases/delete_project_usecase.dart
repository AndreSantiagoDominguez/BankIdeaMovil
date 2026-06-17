import '../repositories/project_repository.dart';

/// Caso de uso para eliminar un proyecto
class DeleteProjectUseCase {
  final ProjectRepository _repository;
  DeleteProjectUseCase(this._repository);

  Future<void> execute(String id) {
    return _repository.deleteProject(id);
  }
}
