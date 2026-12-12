import 'package:flutter_test/flutter_test.dart';
import 'package:warmup_03/validation.dart';

void main() {
  test('email validation', () {
    expect(validateEmail('a@example.com'), isNull);
    expect(validateEmail('wrong'), isNotNull);
    expect(validateEmail(''), isNotNull);
  });
}
