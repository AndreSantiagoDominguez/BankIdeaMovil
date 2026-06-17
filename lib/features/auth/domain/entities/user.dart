/// Entidad de dominio que representa un usuario
class User {
  final String? id;
  final String name;
  final String email;
  final String? password;

  const User({this.id, required this.name, required this.email, this.password});
}
