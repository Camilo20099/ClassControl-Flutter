import 'package:flutter/material.dart';

import '../../shared/presentation/crud_provider.dart';
import '../../shared/presentation/module_descriptor.dart';
import '../../shared/presentation/module_screen.dart';
import '../data/fichas_service.dart';
import '../domain/ficha_model.dart';

class FichasScreen extends StatefulWidget {
  const FichasScreen({super.key});

  @override
  State<FichasScreen> createState() => _FichasScreenState();
}

class _FichasScreenState extends State<FichasScreen> {
  late final CrudProvider<FichaModel> provider;

  @override
  void initState() {
    super.initState();
    provider = CrudProvider<FichaModel>(FichasService())..load();
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScreen<FichaModel>(
      provider: provider,
      descriptor: ModuleDescriptor(
        title: 'Fichas',
        fields: [
          FieldDescriptor(key: 'id', label: 'ID', numeric: true, required: false),
          FieldDescriptor(key: 'codigo_ficha', label: 'Código ficha'),
          FieldDescriptor(key: 'fecha_inicio', label: 'Fecha inicio (YYYY-MM-DD)'),
          FieldDescriptor(key: 'fecha_fin', label: 'Fecha fin (YYYY-MM-DD)'),
          FieldDescriptor(key: 'cantidad_aprendices', label: 'Aprendices', numeric: true),
          FieldDescriptor(key: 'Programas_idProgramas', label: 'Id programa', numeric: true),
          FieldDescriptor(key: 'Jornada_id_jornada', label: 'Id jornada', numeric: true),
          FieldDescriptor(key: 'Modalidad_id_modalidad', label: 'Id modalidad', numeric: true),
          FieldDescriptor(key: 'Nivel_formacion_id_nivel_formacion', label: 'Id nivel formación', numeric: true),
          FieldDescriptor(key: 'Sede_id_sede', label: 'Id sede', numeric: true),
          FieldDescriptor(key: 'Estado_id_estado', label: 'Id estado', numeric: true),
          FieldDescriptor(key: 'Etapa_id_etapa', label: 'Id etapa', numeric: true),
        ],
        idGetter: (e) => e.id,
        toMap: (e) => e.toJson(),
        fromMap: (m) => FichaModel(
          id: m['id'],
          codigoFicha: m['codigo_ficha'],
          fechaInicio: m['fecha_inicio'],
          fechaFin: m['fecha_fin'],
          cantidadAprendices: m['cantidad_aprendices'],
          programaId: m['Programas_idProgramas'],
          jornadaId: m['Jornada_id_jornada'],
          modalidadId: m['Modalidad_id_modalidad'],
          nivelFormacionId: m['Nivel_formacion_id_nivel_formacion'],
          sedeId: m['Sede_id_sede'],
          estadoId: m['Estado_id_estado'],
          etapaId: m['Etapa_id_etapa'],
        ),
      ),
    );
  }
}
