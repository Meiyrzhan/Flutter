import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:practice_12/core/api/api_client.dart';
import 'package:practice_12/core/api/api_exception.dart';
import 'package:practice_12/core/storage/secure_store.dart';
import 'package:practice_12/features/auth/auth_model.dart';
import 'package:practice_12/features/users/user_repository.dart';
import 'package:practice_12/features/users/users_cache.dart';
import '../../fixtures/sample_user.dart';

class MemoryStore extends SecureStore {
  String? token;
  @override
  Future<void> saveToken(String value) async {
    token = value;
  }

  @override
  Future<String?> readToken() async => token;
  @override
  Future<void> clear() async {
    token = null;
  }
}

void main() {
  test('fresh users survive a repository restart and offline retry', () async {
    final directory = await Directory.systemTemp.createTemp('practice12_test');
    addTearDown(() async {
      await directory.delete(recursive: true);
    });
    final cache = UsersCache(directory: directory);
    final online = HttpUserRepository.withClient(
      ApiClient(
        MockClient((_) async => http.Response(jsonEncode([sampleUser()]), 200)),
      ),
      cache: cache,
    );
    final fresh = await online.getAll();
    expect(fresh.fromCache, false);
    online.close();
    final offline = HttpUserRepository.withClient(
      ApiClient(
        MockClient((_) async => throw const SocketException('Offline')),
      ),
      cache: cache,
    );
    final saved = await offline.getAll();
    expect(saved.fromCache, true);
    expect(saved.items.single.name, 'Leanne Graham');
    offline.close();
  });
  test('no cached users means honest offline error', () async {
    final directory = await Directory.systemTemp.createTemp('practice12_empty');
    addTearDown(() async {
      await directory.delete(recursive: true);
    });
    final repo = HttpUserRepository.withClient(
      ApiClient(
        MockClient((_) async => throw const SocketException('Offline')),
      ),
      cache: UsersCache(directory: directory),
    );
    await expectLater(repo.getAll(), throwsA(isA<NoConnectionException>()));
    repo.close();
  });
  test('login writes token, headers use it, logout clears it', () async {
    final store = MemoryStore();
    final auth = AuthModel(store, null);
    await auth.login('demo@example.com', 'password123');
    expect(auth.signedIn, true);
    final restarted = AuthModel(store, await store.readToken());
    expect(restarted.signedIn, true);
    final api = ApiClient(
      MockClient((request) async {
        expect(request.headers['Authorization'], 'Bearer ${store.token}');
        return http.Response('{}', 200);
      }),
      store: store,
    );
    await api.get(Uri.https(api.host, '/users/1'));
    await restarted.logout();
    expect(restarted.signedIn, false);
    expect(await store.readToken(), isNull);
    expect(await api.headers, isNot(contains('Authorization')));
    api.close();
    auth.dispose();
    restarted.dispose();
  });
}
