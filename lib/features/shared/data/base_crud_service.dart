import '../../../core/network/api_client.dart';
import '../domain/module_entity.dart';

typedef FromJson<T> = T Function(Map<String, dynamic> json);

class BaseCrudService<T extends ModuleEntity> {
  BaseCrudService({required this.endpoint, required this.fromJson});

  final String endpoint;
  final FromJson<T> fromJson;
  final ApiClient _api = ApiClient.instance;

  Future<List<T>> getAll() async {
    final result = await _api.get(endpoint);
    final list = (result as List<dynamic>? ?? []);
    return list
        .map((e) => fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<T> create(T model) async {
    final result = await _api.post(endpoint, model.toJson());
    return fromJson(Map<String, dynamic>.from(result as Map));
  }

  Future<T> update(T model) async {
    final id = model.id;
    if (id == null) throw Exception('No se puede actualizar sin id');
    final result = await _api.put('$endpoint/$id', model.toJson());
    return fromJson(Map<String, dynamic>.from(result as Map));
  }

  Future<void> delete(int id) => _api.delete('$endpoint/$id');
}
