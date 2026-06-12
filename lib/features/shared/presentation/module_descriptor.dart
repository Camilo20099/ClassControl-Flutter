import '../domain/module_entity.dart';

class FieldDescriptor {
  FieldDescriptor({
    required this.key,
    required this.label,
    this.numeric = false,
    this.required = true,
  });

  final String key;
  final String label;
  final bool numeric;
  final bool required;
}

class ModuleDescriptor<T extends ModuleEntity> {
  ModuleDescriptor({
    required this.title,
    required this.fields,
    required this.toMap,
    required this.fromMap,
    required this.idGetter,
  });

  final String title;
  final List<FieldDescriptor> fields;
  final Map<String, dynamic> Function(T model) toMap;
  final T Function(Map<String, dynamic> map) fromMap;
  final int? Function(T model) idGetter;
}
