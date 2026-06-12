import '../../shared/domain/module_entity.dart';

class CompetenciaModel extends ModuleEntity {
  CompetenciaModel({
    this.id,
    required this.codigoCompetencias,
    required this.descripcionCompetencias,
    required this.programacionInstructoresId,
  });

  @override
  final int? id;
  final int codigoCompetencias;
  final String descripcionCompetencias;
  final int programacionInstructoresId;

  factory CompetenciaModel.fromJson(Map<String, dynamic> json) => CompetenciaModel(
        id: json['id'] ?? json['id_competencias'],
        codigoCompetencias: json['codigoCompetencias'] ?? 0,
        descripcionCompetencias: json['descripcionCompetencias'] ?? '',
        programacionInstructoresId: json['Programacion_Instructores_id_programacion_Instructores'] ?? 0,
      );

  @override
  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'codigoCompetencias': codigoCompetencias,
        'descripcionCompetencias': descripcionCompetencias,
        'Programacion_Instructores_id_programacion_Instructores': programacionInstructoresId,
      };
}
