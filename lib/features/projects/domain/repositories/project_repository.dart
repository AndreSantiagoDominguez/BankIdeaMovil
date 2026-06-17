import '../entities/project.dart';

/// Contrato del repositorio de proyectos
abstract class ProjectRepository {
  Future<List<Project>> getAllProjects(String userId);
  Future<Project> getProjectById(String id);
  Future<Project> createProject(Map<String, dynamic> data);
  Future<Project> updateProject(String id, Map<String, dynamic> data);
  Future<void> deleteProject(String id);
}
