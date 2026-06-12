import 'package:flutter/material.dart';

import '../../shared/presentation/crud_provider.dart';
import '../../shared/presentation/module_descriptor.dart';
import '../../shared/presentation/module_screen.dart';
import '../data/ambientes_service.dart';
import '../domain/ambiente_model.dart';

class AmbientesScreen extends StatefulWidget {
  const AmbientesScreen({super.key});

  @override
  State<AmbientesScreen> createState() => _AmbientesScreenState();
}

class _AmbientesScreenState extends State<AmbientesScreen> {
  late final CrudProvider<AmbienteModel> provider;

  @override
  void initState() {
    super.initState();
    provider = CrudProvider<AmbienteModel>(AmbientesService())..load();
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScreen<AmbienteModel>(
      provider: provider,
      descriptor: ModuleDescriptor(
        title: 'Ambientes',
        fields: [
          FieldDescriptor(key: 'id', label: 'ID', numeric: true, required: false),
          FieldDescriptor(key: 'descripcion_Ambiente', label: 'Descripción ambiente'),
          FieldDescriptor(key: 'capacidad', label: 'Capacidad', numeric: true),
          FieldDescriptor(key: 'Sede_id_sede', label: 'Id sede', numeric: true),
        ],
        idGetter: (e) => e.id,
        toMap: (e) => e.toJson(),
        fromMap: (m) => AmbienteModel(
          id: m['id'],
          descripcionAmbiente: m['descripcion_Ambiente'],
          capacidad: m['capacidad'],
          sedeId: m['Sede_id_sede'],
        ),
      ),
    );
  }
}
