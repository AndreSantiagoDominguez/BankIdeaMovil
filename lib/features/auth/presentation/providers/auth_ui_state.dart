import '../../domain/entities/user.dart';

/// Estados posibles de la autenticación
enum AuthStatus { initial, loading, success, error }

/// Estado inmutable de la UI de autenticación
class AuthUIState {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;

  AuthUIState({
    this.status = AuthStatus.initial,
    this.user,
    this.errorMessage,
  });

  AuthUIState copyWith({
    AuthStatus? status,
    User? user,
    String? errorMessage,
  }) {
    return AuthUIState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
