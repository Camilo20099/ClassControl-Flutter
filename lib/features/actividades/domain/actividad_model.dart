import '../../shared/domain/module_entity.dart';

class ActividadModel extends ModuleEntity {
  ActividadModel({
    this.id,
    required this.codigoActividad,
    required this.nombreAct,
    required this.descripcion,
    required this.resultadoAprendizajeId,
  });

  @override
  final int? id;
  final int codigoActividad;
  final String nombreAct;
  final String descripcion;
  final int resultadoAprendizajeId;

  factory ActividadModel.fromJson(Map<String, dynamic> json) => ActividadModel(
        id: json['id'] ?? json['id_actividades'],
        codigoActividad: json['codigoActividad'] ?? 0,
        nombreAct: json['nombre_Act'] ?? '',
        descripcion: json['descripcion'] ?? '',
        resultadoAprendizajeId: json['Resultado_aprendizaje_id_resultado_aprendizaje'] ?? 0,
      );

  @override
  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'codigoActividad': codigoActividad,
        'nombre_Act': nombreAct,
        'descripcion': descripcion,
        'Resultado_aprendizaje_id_resultado_aprendizaje': resultadoAprendizajeId,
      };
}
