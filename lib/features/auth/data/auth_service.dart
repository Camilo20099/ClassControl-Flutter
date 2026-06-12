import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../domain/user_model.dart';

class AuthService {
  final ApiClient _api = ApiClient.instance;

  Future<UserModel> login(String username, String password) async {
    final result = await _api.post(ApiEndpoints.login, {
      'username': username,
      'clave': password,
    });
    return UserModel.fromJson(Map<String, dynamic>.from(result as Map));
  }

  Future<UserModel> register(Map<String, dynamic> payload) async {
    final result = await _api.post(ApiEndpoints.register, payload);
    return UserModel.fromJson(Map<String, dynamic>.from(result as Map));
  }
}
