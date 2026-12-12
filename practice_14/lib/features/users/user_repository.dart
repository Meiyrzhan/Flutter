import '../../core/api/api_client.dart';
import '../../core/api/api_exception.dart';
import 'user.dart';
import 'users_cache.dart';

typedef UsersResult = ({List<User> items, bool fromCache});

abstract interface class UserRepository {
  Future<UsersResult> getAll({int? id});
  Future<User> getById(int id);
  Future<User> create(User draft);
  void close();
}

class HttpUserRepository implements UserRepository {
  HttpUserRepository.withClient(this._api, {UsersCache? cache})
    : _cache = cache;

  final ApiClient _api;
  final UsersCache? _cache;

  @override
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

  @override
  Future<User> getById(int id) async {
    final uri = Uri.https(_api.host, '/users/$id');
    final data = await _api.get(uri);
    return _parseUser(data, 'users/$id');
  }

  @override
  Future<User> create(User draft) async {
    final uri = Uri.https(_api.host, '/users');
    final data = await _api.post(uri, draft.toJson());
    return _parseUser(data, 'POST users');
  }

  User _parseUser(Object? data, String location) {
    try {
      return User.fromJson(data as Map<String, dynamic>);
    } on TypeError catch (error) {
      if (data is Map<String, dynamic> &&
          data['address'] is Map<String, dynamic>) {
        final address = data['address'] as Map<String, dynamic>;
        final geo = address['geo'];
        if (geo is Map<String, dynamic> && geo['lat'] is! String) {
          throw const BadResponseException('users: lat is not a String');
        }
      }
      throw BadResponseException('$location: $error');
    } on FormatException catch (error) {
      throw BadResponseException('$location: $error');
    }
  }

  @override
  void close() => _api.close();
}
