import '../../shared/domain/module_entity.dart';

class InstructorModel extends ModuleEntity {
  InstructorModel({
    this.id,
    required this.nombres,
    required this.apellidos,
    required this.identificacion,
    required this.correo,
    required this.telefono,
    required this.profesion,
    this.activo = 1,
  });

  @override
  final int? id;
  final String nombres;
  final String apellidos;
  final String identificacion;
  final String correo;
  final String telefono;
  final String profesion;
  final int activo;

  factory InstructorModel.fromJson(Map<String, dynamic> json) => InstructorModel(
        id: json['id'] ?? json['id_usuarios'],
        nombres: json['nombres'] ?? '',
        apellidos: json['apellidos'] ?? '',
        identificacion: json['identificacion'] ?? '',
        correo: json['correo'] ?? '',
        telefono: json['telefono'] ?? '',
        profesion: json['profesion'] ?? '',
        activo: json['activo'] ?? 1,
      );

  @override
  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'nombres': nombres,
        'apellidos': apellidos,
        'identificacion': identificacion,
        'correo': correo,
        'telefono': telefono,
        'profesion': profesion,
        'activo': activo,
      };
}
