import '../../shared/domain/module_entity.dart';

class AmbienteModel extends ModuleEntity {
  AmbienteModel({
    this.id,
    required this.descripcionAmbiente,
    required this.capacidad,
    required this.sedeId,
  });

  @override
  final int? id;
  final String descripcionAmbiente;
  final int capacidad;
  final int sedeId;

  factory AmbienteModel.fromJson(Map<String, dynamic> json) => AmbienteModel(
        id: json['id'] ?? json['id_ambientes'],
        descripcionAmbiente: json['descripcion_Ambiente'] ?? '',
        capacidad: json['capacidad'] ?? 0,
        sedeId: json['Sede_id_sede'] ?? 0,
      );

  @override
  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'descripcion_Ambiente': descripcionAmbiente,
        'capacidad': capacidad,
        'Sede_id_sede': sedeId,
      };
}
