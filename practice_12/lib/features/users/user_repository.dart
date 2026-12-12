import 'package:http/http.dart' as http;

import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_cache.dart';
import '../../core/storage/secure_store.dart';

typedef UsersResult = ({List<User> items, bool fromCache});

class UserRepository {
  UserRepository(this._api, {UsersCache? cache}) : _cache = cache;

  factory UserRepository.live({
    String host = 'jsonplaceholder.typicode.com',
    SecureStore? store,
  }) {
    return UserRepository(
      ApiClient(http.Client(), host: host, store: store),
      cache: const UsersCache(),
    );
  }

  final ApiClient _api;
  final UsersCache? _cache;

  Future<UsersResult> getAll({int? id}) async {
    final cache = _cache;
    if (id != null || cache == null) {
      return (items: await _fetch(id: id), fromCache: false);
    }
    try {
      final fresh = await _fetch();
      await cache.save(fresh);
      return (items: fresh, fromCache: false);
    } on NoConnectionException {
      final saved = await _readCache(cache);
      if (saved == null) rethrow;
      return (items: saved, fromCache: true);
    } on Exception catch (e) {
      if (e is ApiException) rethrow;
      throw BadResponseException('Cache: $e');
    }
  }

  Future<List<User>?> _readCache(UsersCache cache) async {
    try {
      return await cache.load();
    } on Exception catch (e) {
      throw BadResponseException('Cache: $e');
    } on TypeError catch (e) {
      throw BadResponseException('Cache: $e');
    }
  }

  Future<List<User>> _fetch({int? id}) async {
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
