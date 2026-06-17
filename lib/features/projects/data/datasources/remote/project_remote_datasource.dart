import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/project_model.dart';
import 'constants/project_api_constants.dart';

/// Contrato para el datasource remoto de proyectos
abstract class ProjectRemoteDataSource {
  Future<List<ProjectModel>> getAllProjects(String userId);
  Future<ProjectModel> getProjectById(String id);
  Future<ProjectModel> createProject(Map<String, dynamic> data);
  Future<ProjectModel> updateProject(String id, Map<String, dynamic> data);
  Future<void> deleteProject(String id);
}

/// Implementación que consume la API REST de proyectos
class ProjectRemoteDataSourceImpl implements ProjectRemoteDataSource {
  final http.Client _client;

  ProjectRemoteDataSourceImpl({required http.Client client}) : _client = client;

  @override
  Future<List<ProjectModel>> getAllProjects(String userId) async {
    final response = await _client.get(
      Uri.parse('${ProjectApiConstants.baseUrl}${ProjectApiConstants.projectsEndpoint}?userId=$userId'),
      headers: ProjectApiConstants.headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => ProjectModel.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar proyectos');
    }
  }

  @override
  Future<ProjectModel> getProjectById(String id) async {
    final response = await _client.get(
      Uri.parse('${ProjectApiConstants.baseUrl}${ProjectApiConstants.projectsEndpoint}/$id'),
      headers: ProjectApiConstants.headers,
    );

    if (response.statusCode == 200) {
      return ProjectModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Proyecto no encontrado');
    }
  }

  @override
  Future<ProjectModel> createProject(Map<String, dynamic> data) async {
    final response = await _client.post(
      Uri.parse('${ProjectApiConstants.baseUrl}${ProjectApiConstants.projectsEndpoint}'),
      headers: ProjectApiConstants.headers,
      body: jsonEncode(data),
    );

    if (response.statusCode == 201) {
      return ProjectModel.fromJson(jsonDecode(response.body));
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Error al crear proyecto');
    }
  }

  @override
  Future<ProjectModel> updateProject(String id, Map<String, dynamic> data) async {
    final response = await _client.put(
      Uri.parse('${ProjectApiConstants.baseUrl}${ProjectApiConstants.projectsEndpoint}/$id'),
      headers: ProjectApiConstants.headers,
      body: jsonEncode(data),
    );

    if (response.statusCode == 200) {
      return ProjectModel.fromJson(jsonDecode(response.body));
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Error al actualizar proyecto');
    }
  }

  @override
  Future<void> deleteProject(String id) async {
    final response = await _client.delete(
      Uri.parse('${ProjectApiConstants.baseUrl}${ProjectApiConstants.projectsEndpoint}/$id'),
      headers: ProjectApiConstants.headers,
    );

    if (response.statusCode != 200) {
      throw Exception('Error al eliminar proyecto');
    }
  }
}
