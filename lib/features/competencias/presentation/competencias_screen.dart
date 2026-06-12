import 'package:flutter/material.dart';

import '../../shared/presentation/crud_provider.dart';
import '../../shared/presentation/module_descriptor.dart';
import '../../shared/presentation/module_screen.dart';
import '../data/competencias_service.dart';
import '../domain/competencia_model.dart';

class CompetenciasScreen extends StatefulWidget {
  const CompetenciasScreen({super.key});

  @override
  State<CompetenciasScreen> createState() => _CompetenciasScreenState();
}

class _CompetenciasScreenState extends State<CompetenciasScreen> {
  late final CrudProvider<CompetenciaModel> provider;

  @override
  void initState() {
    super.initState();
    provider = CrudProvider<CompetenciaModel>(CompetenciasService())..load();
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScreen<CompetenciaModel>(
      provider: provider,
      descriptor: ModuleDescriptor(
        title: 'Competencias',
        fields: [
          FieldDescriptor(key: 'id', label: 'ID', numeric: true, required: false),
          FieldDescriptor(key: 'codigoCompetencias', label: 'Código competencia', numeric: true),
          FieldDescriptor(key: 'descripcionCompetencias', label: 'Descripción'),
          FieldDescriptor(
            key: 'Programacion_Instructores_id_programacion_Instructores',
            label: 'Id programación instructor',
            numeric: true,
          ),
        ],
        idGetter: (e) => e.id,
        toMap: (e) => e.toJson(),
        fromMap: (m) => CompetenciaModel(
          id: m['id'],
          codigoCompetencias: m['codigoCompetencias'],
          descripcionCompetencias: m['descripcionCompetencias'],
          programacionInstructoresId: m['Programacion_Instructores_id_programacion_Instructores'],
        ),
      ),
    );
  }
}
