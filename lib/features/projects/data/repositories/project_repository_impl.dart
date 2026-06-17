import '../../domain/entities/project.dart';
import '../../domain/repositories/project_repository.dart';
import '../datasources/remote/project_remote_datasource.dart';

/// Implementación del repositorio de proyectos
class ProjectRepositoryImpl implements ProjectRepository {
  final ProjectRemoteDataSource _remoteDatasource;

  ProjectRepositoryImpl({required ProjectRemoteDataSource remoteDatasource})
      : _remoteDatasource = remoteDatasource;

  @override
  Future<List<Project>> getAllProjects(String userId) {
    return _remoteDatasource.getAllProjects(userId);
  }

  @override
  Future<Project> getProjectById(String id) {
    return _remoteDatasource.getProjectById(id);
  }

  @override
  Future<Project> createProject(Map<String, dynamic> data) {
    return _remoteDatasource.createProject(data);
  }

  @override
  Future<Project> updateProject(String id, Map<String, dynamic> data) {
    return _remoteDatasource.updateProject(id, data);
  }

  @override
  Future<void> deleteProject(String id) {
    return _remoteDatasource.deleteProject(id);
  }
}
