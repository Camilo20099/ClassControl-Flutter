import 'package:flutter/material.dart';
import '../data/base_crud_service.dart';
import '../domain/module_entity.dart';

class CrudProvider<T extends ModuleEntity> extends ChangeNotifier {
  CrudProvider(this._service);

  final BaseCrudService<T> _service;

  bool loading = false;
  String? error;
  List<T> items = [];

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      items = await _service.getAll();
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> save(T model) async {
    try {
      if (model.id == null) {
        await _service.create(model);
      } else {
        await _service.update(model);
      }
      await load();
    } catch (e) {
      error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> remove(int id) async {
    try {
      await _service.delete(id);
      await load();
    } catch (e) {
      error = e.toString();
      notifyListeners();
      rethrow;
    }
  }
}
