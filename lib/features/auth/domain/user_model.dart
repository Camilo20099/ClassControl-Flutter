class UserModel {
  UserModel({
    required this.id,
    required this.nombre,
    required this.apellido,
    required this.username,
    required this.correo,
    required this.rol,
    this.token,
  });

  final int id;
  final String nombre;
  final String apellido;
  final String username;
  final String correo;
  final String rol;
  final String? token;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      nombre: json['nombres'] ?? '',
      apellido: json['apellidos'] ?? '',
      username: json['username'] ?? '',
      correo: json['correo'] ?? '',
      rol: json['rol'] ?? 'Aprendiz',
      token: json['token'],
    );
  }
}
