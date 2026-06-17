import 'package:flutter/material.dart';
import '../../domain/usecases/sign_in_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import 'auth_ui_state.dart';

/// Provider que actúa como ViewModel para autenticación
class AuthProvider extends ChangeNotifier {
  final SignInUseCase _signInUseCase;
  final RegisterUseCase _registerUseCase;

  AuthUIState _state = AuthUIState();
  AuthUIState get state => _state;

  AuthProvider({
    required SignInUseCase signInUseCase,
    required RegisterUseCase registerUseCase,
  })  : _signInUseCase = signInUseCase,
        _registerUseCase = registerUseCase;

  /// Inicia sesión con email y contraseña
  Future<void> signIn({required String email, required String password}) async {
    _state = _state.copyWith(status: AuthStatus.loading);
    notifyListeners();
    try {
      final user = await _signInUseCase.execute(email: email, password: password);
      _state = _state.copyWith(status: AuthStatus.success, user: user);
    } catch (e) {
      _state = _state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      notifyListeners();
    }
  }

  /// Registra un nuevo usuario
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    _state = _state.copyWith(status: AuthStatus.loading);
    notifyListeners();
    try {
      final user = await _registerUseCase.execute(
        name: name,
        email: email,
        password: password,
      );
      _state = _state.copyWith(status: AuthStatus.success, user: user);
    } catch (e) {
      _state = _state.copyWith(
        status: AuthStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      notifyListeners();
    }
  }

  /// Resetea el estado a initial
  void resetState() {
    _state = AuthUIState();
    notifyListeners();
  }
}
