import 'package:flutter_test/flutter_test.dart';
import 'package:practice_10/api/fake_api.dart';

void main() {
  test('fake API returns students and fails every third request', () async {
    final api = FakeApi();
    expect((await api.fetchStudents()).length, 6);
    expect((await api.fetchStudents()).length, 6);
    await expectLater(
        api.fetchStudents(), throwsA(isA<NoConnectionException>()));
    expect(api.calls, 3);
  });

  test('fake API supports an empty response', () async {
    expect(await FakeApi(empty: true).fetchStudents(), isEmpty);
  });

  test('save rejects every second call', () async {
    final api = FakeApi();
    await api.save(6);
    await expectLater(api.save(6), throwsA(isA<StateError>()));
  });
}
