import 'package:flutter/material.dart';

import '../../shared/presentation/crud_provider.dart';
import '../../shared/presentation/module_descriptor.dart';
import '../../shared/presentation/module_screen.dart';
import '../data/programas_service.dart';
import '../domain/programa_model.dart';

class ProgramasScreen extends StatefulWidget {
  const ProgramasScreen({super.key});

  @override
  State<ProgramasScreen> createState() => _ProgramasScreenState();
}

class _ProgramasScreenState extends State<ProgramasScreen> {
  late final CrudProvider<ProgramaModel> provider;

  @override
  void initState() {
    super.initState();
    provider = CrudProvider<ProgramaModel>(ProgramasService())..load();
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScreen<ProgramaModel>(
      provider: provider,
      descriptor: ModuleDescriptor(
        title: 'Programas',
        fields: [
          FieldDescriptor(key: 'id', label: 'ID', numeric: true, required: false),
          FieldDescriptor(key: 'codigo_programa', label: 'Código programa', numeric: true),
          FieldDescriptor(key: 'nombre_programa', label: 'Nombre programa'),
        ],
        idGetter: (e) => e.id,
        toMap: (e) => e.toJson(),
        fromMap: (m) => ProgramaModel(
          id: m['id'],
          codigoPrograma: m['codigo_programa'],
          nombrePrograma: m['nombre_programa'],
        ),
      ),
    );
  }
}
