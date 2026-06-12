import 'package:flutter/material.dart';

import '../../shared/presentation/crud_provider.dart';
import '../../shared/presentation/module_descriptor.dart';
import '../../shared/presentation/module_screen.dart';
import '../data/actividades_service.dart';
import '../domain/actividad_model.dart';

class ActividadesScreen extends StatefulWidget {
  const ActividadesScreen({super.key});

  @override
  State<ActividadesScreen> createState() => _ActividadesScreenState();
}

class _ActividadesScreenState extends State<ActividadesScreen> {
  late final CrudProvider<ActividadModel> provider;

  @override
  void initState() {
    super.initState();
    provider = CrudProvider<ActividadModel>(ActividadesService())..load();
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScreen<ActividadModel>(
      provider: provider,
      descriptor: ModuleDescriptor(
        title: 'Actividades',
        fields: [
          FieldDescriptor(key: 'id', label: 'ID', numeric: true, required: false),
          FieldDescriptor(key: 'codigoActividad', label: 'Código actividad', numeric: true),
          FieldDescriptor(key: 'nombre_Act', label: 'Nombre actividad'),
          FieldDescriptor(key: 'descripcion', label: 'Descripción'),
          FieldDescriptor(
              key: 'Resultado_aprendizaje_id_resultado_aprendizaje',
              label: 'Id resultado aprendizaje',
              numeric: true),
        ],
        idGetter: (e) => e.id,
        toMap: (e) => e.toJson(),
        fromMap: (m) => ActividadModel(
          id: m['id'],
          codigoActividad: m['codigoActividad'],
          nombreAct: m['nombre_Act'],
          descripcion: m['descripcion'],
          resultadoAprendizajeId: m['Resultado_aprendizaje_id_resultado_aprendizaje'],
        ),
      ),
    );
  }
}
