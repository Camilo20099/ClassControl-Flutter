import '../../shared/domain/module_entity.dart';

class ProgramaModel extends ModuleEntity {
  ProgramaModel({
    this.id,
    required this.codigoPrograma,
    required this.nombrePrograma,
  });

  @override
  final int? id;
  final int codigoPrograma;
  final String nombrePrograma;

  factory ProgramaModel.fromJson(Map<String, dynamic> json) => ProgramaModel(
        id: json['id'] ?? json['idProgramas'],
        codigoPrograma: json['codigo_programa'] ?? 0,
        nombrePrograma: json['nombre_programa'] ?? '',
      );

  @override
  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'codigo_programa': codigoPrograma,
        'nombre_programa': nombrePrograma,
      };
}
