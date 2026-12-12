import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:practice_12/features/users/user.dart';
import 'package:practice_12/features/users/user_repository.dart';
import 'package:practice_12/features/users/users_model.dart';
import '../../fakes/fake_user_repository.dart';
import '../../fixtures/sample_user.dart';

class BrokenRepository extends FakeUserRepository {
  @override
  Future<UsersResult> getAll({int? id}) async {
    await Future<void>.value();
    final json = sampleUser();
    final geo =
        (json['address'] as Map<String, dynamic>)['geo']
            as Map<String, dynamic>;
    geo['lat'] = -37.3159;
    return (items: [User.fromJson(json)], fromCache: false);
  }
}

void main() {
  test('reproduce numeric lat stack trace', () async {
    final model = UsersModel(BrokenRepository());
    addTearDown(model.dispose);
    try {
      await model.load();
      fail('Expected the malformed latitude to throw');
    } on TypeError catch (error, trace) {
      if (const bool.fromEnvironment('TRACE_LAT')) {
        stdout.writeln('TRACE START');
        stdout.writeln(error);
        stdout.writeln(trace);
        stdout.writeln('TRACE END');
      }
      expect(trace.toString(), contains('Geo.fromJson'));
      expect(trace.toString(), contains('UsersModel.load'));
    }
  });
}
