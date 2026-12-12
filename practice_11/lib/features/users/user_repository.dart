import 'package:http/http.dart' as http;

import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';

class UserRepository {
  UserRepository(this._api);

  factory UserRepository.live({String host = 'jsonplaceholder.typicode.com'}) {
    return UserRepository(ApiClient(http.Client(), host: host));
  }

  final ApiClient _api;

  Future<List<User>> getAll({int? id}) async {
    final uri = Uri.https(
      _api.host,
      '/users',
      id == null ? null : {'id': '$id'},
    );
    final data = await _api.get(uri);
    if (data is! List) {
      throw const BadResponseException('users: expected a list');
    }
    return [
      for (var i = 0; i < data.length; i++) _parseUser(data[i], 'users[$i]'),
    ];
  }

  Future<User> getById(int id) async {
    final uri = Uri.https(_api.host, '/users/$id');
    final data = await _api.get(uri);
    return _parseUser(data, 'users/$id');
  }

  Future<User> create(User draft) async {
    final uri = Uri.https(_api.host, '/users');
    final data = await _api.post(uri, draft.toJson());
    return _parseUser(data, 'POST users');
  }

  User _parseUser(Object? data, String location) {
    try {
      return User.fromJson(data as Map<String, dynamic>);
    } on Object catch (error) {
      throw BadResponseException('$location: $error');
    }
  }

  void close() => _api.close();
}
