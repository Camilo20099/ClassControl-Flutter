import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/validators.dart';
import '../domain/module_entity.dart';
import 'crud_provider.dart';
import 'module_descriptor.dart';

class ModuleScreen<T extends ModuleEntity> extends StatelessWidget {
  const ModuleScreen({
    super.key,
    required this.descriptor,
    required this.provider,
  });

  final ModuleDescriptor<T> descriptor;
  final CrudProvider<T> provider;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: provider,
      child: Consumer<CrudProvider<T>>(
        builder: (context, state, _) {
          return Scaffold(
            appBar: AppBar(title: Text(descriptor.title)),
            body: RefreshIndicator(
              onRefresh: state.load,
              child: _content(state),
            ),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () => _openForm(context, state),
              icon: const Icon(Icons.add),
              label: const Text('Nuevo'),
            ),
          );
        },
      ),
    );
  }

  Widget _content(CrudProvider<T> state) {
    if (state.loading) return const Center(child: CircularProgressIndicator());
    if (state.error != null) {
      return ListView(
        children: [
          const SizedBox(height: 140),
          Icon(Icons.error_outline, size: 56, color: Colors.red.shade400),
          const SizedBox(height: 8),
          Center(child: Text(state.error!, textAlign: TextAlign.center)),
        ],
      );
    }
    if (state.items.isEmpty) {
      return ListView(
        children: const [
          SizedBox(height: 160),
          Center(child: Text('Sin registros disponibles')),
        ],
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: state.items.length,
      itemBuilder: (context, index) {
        final item = state.items[index];
        final values = descriptor.toMap(item);
        final subtitle = descriptor.fields
            .where((f) => f.key != 'id')
            .take(3)
            .map((f) => '${f.label}: ${values[f.key]}')
            .join(' • ');
        return Card(
          child: ListTile(
            title: Text('${descriptor.title} #${descriptor.idGetter(item) ?? '-'}'),
            subtitle: Text(subtitle),
            trailing: Wrap(
              spacing: 8,
              children: [
                IconButton(
                  onPressed: () => _openForm(context, state, current: item),
                  icon: const Icon(Icons.edit),
                ),
                IconButton(
                  onPressed: () async {
                    final id = descriptor.idGetter(item);
                    if (id == null) return;
                    await state.remove(id);
                  },
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _openForm(
    BuildContext context,
    CrudProvider<T> state, {
    T? current,
  }) async {
    final formKey = GlobalKey<FormState>();
    final initial = current != null ? descriptor.toMap(current) : <String, dynamic>{};
    final controllers = {
      for (final field in descriptor.fields)
        field.key: TextEditingController(
          text: initial[field.key]?.toString() ?? '',
        ),
    };

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(current == null ? 'Crear ${descriptor.title}' : 'Editar ${descriptor.title}'),
        content: SizedBox(
          width: 450,
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: descriptor.fields
                    .where((f) => f.key != 'id')
                    .map(
                      (field) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TextFormField(
                          controller: controllers[field.key],
                          keyboardType: field.numeric
                              ? TextInputType.number
                              : TextInputType.text,
                          decoration: InputDecoration(labelText: field.label),
                          validator: (value) {
                            if (!field.required) return null;
                            if (field.numeric) {
                              return Validators.numeric(value, campo: field.label);
                            }
                            return Validators.requiredField(value, campo: field.label);
                          },
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                Navigator.pop(ctx, true);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final data = {
      if (current != null) 'id': descriptor.idGetter(current),
      for (final field in descriptor.fields)
        if (field.key != 'id')
          field.key: field.numeric
              ? int.parse(controllers[field.key]!.text.trim())
              : controllers[field.key]!.text.trim(),
    };

    final model = descriptor.fromMap(data);
    await state.save(model);
  }
}
