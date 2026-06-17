import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/local/auth_local_data_source.dart';
import '../../features/auth/data/datasources/remote/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/sign_in_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';

import '../../features/projects/data/datasources/remote/project_remote_datasource.dart';
import '../../features/projects/data/repositories/project_repository_impl.dart';
import '../../features/projects/domain/repositories/project_repository.dart';
import '../../features/projects/domain/usecases/get_all_projects_usecase.dart';
import '../../features/projects/domain/usecases/create_project_usecase.dart';
import '../../features/projects/domain/usecases/update_project_usecase.dart';
import '../../features/projects/domain/usecases/delete_project_usecase.dart';
import '../../features/projects/presentation/providers/project_provider.dart';

/// Inyección de dependencias manual — igual que el repo de referencia
class DI {
  static late final SharedPreferences _sharedPreferences;
  static late final http.Client _httpClient;

  static late final AuthLocalDataSource _authLocalDataSource;
  static late final AuthRemoteDataSource _authRemoteDataSource;
  static late final ProjectRemoteDataSource _projectRemoteDataSource;

  static late final AuthRepository _authRepository;
  static late final ProjectRepository _projectRepository;

  static late final SignInUseCase _signInUseCase;
  static late final RegisterUseCase _registerUseCase;
  static late final GetAllProjectsUseCase _getAllProjectsUseCase;
  static late final CreateProjectUseCase _createProjectUseCase;
  static late final UpdateProjectUseCase _updateProjectUseCase;
  static late final DeleteProjectUseCase _deleteProjectUseCase;

  /// Inicializa todas las dependencias
  static Future<void> init() async {
    _sharedPreferences = await SharedPreferences.getInstance();
    _httpClient = http.Client();

    _authLocalDataSource = AuthLocalDataSourceImpl(sharedPreferences: _sharedPreferences);
    _authRemoteDataSource = AuthRemoteDataSourceImpl(client: _httpClient);
    _projectRemoteDataSource = ProjectRemoteDataSourceImpl(client: _httpClient);

    _authRepository = AuthRepositoryImpl(
      remoteDataSource: _authRemoteDataSource,
      localDataSource: _authLocalDataSource,
    );
    _projectRepository = ProjectRepositoryImpl(remoteDatasource: _projectRemoteDataSource);

    _signInUseCase = SignInUseCase(_authRepository);
    _registerUseCase = RegisterUseCase(_authRepository);
    _getAllProjectsUseCase = GetAllProjectsUseCase(_projectRepository);
    _createProjectUseCase = CreateProjectUseCase(_projectRepository);
    _updateProjectUseCase = UpdateProjectUseCase(_projectRepository);
    _deleteProjectUseCase = DeleteProjectUseCase(_projectRepository);
  }

  /// Expone el datasource local para el SplashRouter
  static AuthLocalDataSource get authLocalDataSource => _authLocalDataSource;

  static AuthProvider get authProvider =>
      AuthProvider(signInUseCase: _signInUseCase, registerUseCase: _registerUseCase);

  static ProjectProvider get projectProvider => ProjectProvider(
    getAllProjectsUseCase: _getAllProjectsUseCase,
    createProjectUseCase: _createProjectUseCase,
    updateProjectUseCase: _updateProjectUseCase,
    deleteProjectUseCase: _deleteProjectUseCase,
  );
}
