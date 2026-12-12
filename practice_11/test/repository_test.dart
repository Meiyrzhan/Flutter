import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:practice_11/core/api/api_client.dart';
import 'package:practice_11/core/api/api_exception.dart';
import 'package:practice_11/features/users/user.dart';
import 'package:practice_11/features/users/user_repository.dart';

import 'sample_user.dart';

void main() {
  test('GET list and filtered GET use correct paths and query', () async {
    final client = MockClient((request) async {
      expect(request.headers['Accept'], 'application/json');
      expect(request.url.path, '/users');
      if (request.url.queryParameters['id'] == '3') {
        return http.Response(jsonEncode([sampleUser()..['id'] = 3]), 200);
      }
      return http.Response(jsonEncode([sampleUser()]), 200);
    });
    final repository = UserRepository(ApiClient(client));

    final all = await repository.getAll();
    final filtered = await repository.getAll(id: 3);

    expect(all.single.name, 'Leanne Graham');
    expect(filtered.single.id, 3);
    repository.close();
  });

  test(
    'GET missing user maps HTTP 404 before parsing the empty body',
    () async {
      final repository = UserRepository(
        ApiClient(MockClient((_) async => http.Response('{}', 404))),
      );
      await expectLater(
        repository.getById(999),
        throwsA(isA<NotFoundException>()),
      );
      repository.close();
    },
  );

  test('HTTP 401 and 5xx become typed exceptions', () async {
    for (final status in [401, 503]) {
      final repository = UserRepository(
        ApiClient(MockClient((_) async => http.Response('{}', status))),
      );
      if (status == 401) {
        await expectLater(
          repository.getById(1),
          throwsA(isA<UnauthorizedException>()),
        );
      } else {
        await expectLater(
          repository.getById(1),
          throwsA(
            isA<ServerException>().having((e) => e.status, 'status', 503),
          ),
        );
      }
      repository.close();
    }
  });

  test('bad JSON and bad field types become BadResponseException', () async {
    for (final body in ['not json', '{}']) {
      final repository = UserRepository(
        ApiClient(MockClient((_) async => http.Response(body, 200))),
      );
      await expectLater(
        repository.getById(1),
        throwsA(isA<BadResponseException>()),
      );
      repository.close();
    }
  });

  test('a disconnected network becomes NoConnectionException', () async {
    final repository = UserRepository(
      ApiClient(
        MockClient(
          (_) async => throw const SocketException('No route to host'),
        ),
      ),
    );
    await expectLater(
      repository.getAll(),
      throwsA(isA<NoConnectionException>()),
    );
    repository.close();
  });

  test('POST sends nested JSON and reads the new id', () async {
    var calls = 0;
    final repository = UserRepository(
      ApiClient(
        MockClient((request) async {
          calls++;
          expect(request.method, 'POST');
          expect(request.url.path, '/users');
          expect(request.headers['Content-Type'], contains('application/json'));
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          expect(body['name'], 'New Student');
          expect(body['company'], isA<Map<String, dynamic>>());
          return http.Response(jsonEncode({...body, 'id': 11}), 201);
        }),
      ),
    );

    final created = await repository.create(
      User.draft(
        name: 'New Student',
        username: 'student1',
        email: 'student@example.com',
      ),
    );

    expect(created.id, 11);
    expect(calls, 1);
    repository.close();
  });
}
