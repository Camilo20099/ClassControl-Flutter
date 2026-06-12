import 'package:flutter/material.dart';

import '../../shared/presentation/crud_provider.dart';
import '../../shared/presentation/module_descriptor.dart';
import '../../shared/presentation/module_screen.dart';
import '../data/instructores_service.dart';
import '../domain/instructor_model.dart';

class InstructoresScreen extends StatefulWidget {
  const InstructoresScreen({super.key});

  @override
  State<InstructoresScreen> createState() => _InstructoresScreenState();
}

class _InstructoresScreenState extends State<InstructoresScreen> {
  late final CrudProvider<InstructorModel> provider;

  @override
  void initState() {
    super.initState();
    provider = CrudProvider<InstructorModel>(InstructoresService())..load();
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScreen<InstructorModel>(
      provider: provider,
      descriptor: ModuleDescriptor(
        title: 'Instructores',
        fields: [
          FieldDescriptor(key: 'id', label: 'ID', numeric: true, required: false),
          FieldDescriptor(key: 'nombres', label: 'Nombres'),
          FieldDescriptor(key: 'apellidos', label: 'Apellidos'),
          FieldDescriptor(key: 'identificacion', label: 'Identificación', numeric: true),
          FieldDescriptor(key: 'correo', label: 'Correo'),
          FieldDescriptor(key: 'telefono', label: 'Teléfono', numeric: true),
          FieldDescriptor(key: 'profesion', label: 'Profesión'),
          FieldDescriptor(key: 'activo', label: 'Activo (1/0)', numeric: true),
        ],
        idGetter: (e) => e.id,
        toMap: (e) => e.toJson(),
        fromMap: (m) => InstructorModel(
          id: m['id'],
          nombres: m['nombres'],
          apellidos: m['apellidos'],
          identificacion: m['identificacion'].toString(),
          correo: m['correo'],
          telefono: m['telefono'].toString(),
          profesion: m['profesion'],
          activo: m['activo'] ?? 1,
        ),
      ),
    );
  }
}
