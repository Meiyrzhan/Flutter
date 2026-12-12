import 'package:flutter_test/flutter_test.dart';
import 'package:practice_12/features/users/user.dart';

import '../../fixtures/sample_user.dart';

void main() {
  test('nested user JSON round-trips without losing company.bs', () {
    final json = sampleUser();
    final user = User.fromJson(json);
    final result = User.fromJson(user.toJson());

    expect(user.name, 'Leanne Graham');
    expect(user.address.city, 'Gwenborough');
    expect(user.address.geo.lat, -37.3159);
    expect(user.company.catchPhrase, 'Multi-layered client-server neural-net');
    expect(result.toJson(), json);
    expect(result, user);
  });

  test('website may be missing or null', () {
    final json = sampleUser()..remove('website');
    final user = User.fromJson(json);
    expect(user.website, isNull);
    expect(user.toJson()['website'], isNull);
  });

  test('phoneDigits keeps only digits and plus', () {
    final user = User.fromJson(sampleUser());
    expect(user.phoneDigits, '1770736803156442');
  });

  test('incorrect JSON types throw instead of silently converting', () {
    final badId = sampleUser()..['id'] = '1';
    expect(() => User.fromJson(badId), throwsA(isA<TypeError>()));

    final badGeo = sampleUser();
    final address = badGeo['address'] as Map<String, dynamic>;
    final geo = address['geo'] as Map<String, dynamic>;
    geo['lat'] = -37.3159;
    expect(() => User.fromJson(badGeo), throwsA(isA<TypeError>()));
  });
}
