import '../../shared/domain/module_entity.dart';

class FichaModel extends ModuleEntity {
  FichaModel({
    this.id,
    required this.codigoFicha,
    required this.fechaInicio,
    required this.fechaFin,
    required this.cantidadAprendices,
    required this.programaId,
    required this.jornadaId,
    required this.modalidadId,
    required this.nivelFormacionId,
    required this.sedeId,
    required this.estadoId,
    required this.etapaId,
  });

  @override
  final int? id;
  final String codigoFicha;
  final String fechaInicio;
  final String fechaFin;
  final int cantidadAprendices;
  final int programaId;
  final int jornadaId;
  final int modalidadId;
  final int nivelFormacionId;
  final int sedeId;
  final int estadoId;
  final int etapaId;

  factory FichaModel.fromJson(Map<String, dynamic> json) => FichaModel(
        id: json['id'] ?? json['id_ficha'],
        codigoFicha: json['codigo_ficha'] ?? '',
        fechaInicio: json['fecha_inicio'] ?? '',
        fechaFin: json['fecha_fin'] ?? '',
        cantidadAprendices: json['cantidad_aprendices'] ?? 0,
        programaId: json['Programas_idProgramas'] ?? 0,
        jornadaId: json['Jornada_id_jornada'] ?? 0,
        modalidadId: json['Modalidad_id_modalidad'] ?? 0,
        nivelFormacionId: json['Nivel_formacion_id_nivel_formacion'] ?? 0,
        sedeId: json['Sede_id_sede'] ?? 0,
        estadoId: json['Estado_id_estado'] ?? 0,
        etapaId: json['Etapa_id_etapa'] ?? 0,
      );

  @override
  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'codigo_ficha': codigoFicha,
        'fecha_inicio': fechaInicio,
        'fecha_fin': fechaFin,
        'cantidad_aprendices': cantidadAprendices,
        'Programas_idProgramas': programaId,
        'Jornada_id_jornada': jornadaId,
        'Modalidad_id_modalidad': modalidadId,
        'Nivel_formacion_id_nivel_formacion': nivelFormacionId,
        'Sede_id_sede': sedeId,
        'Estado_id_estado': estadoId,
        'Etapa_id_etapa': etapaId,
      };
}
