import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Example Tests', () {
    test('basic arithmetic', () {
      expect(1 + 1, equals(2));
      expect(2 * 3, equals(6));
    });

    test('string operations', () {
      const str = 'Flutter';
      expect(str.length, equals(7));
      expect(str.toLowerCase(), equals('flutter'));
    });

    test('list operations', () {
      final list = [1, 2, 3, 4, 5];
      expect(list.length, equals(5));
      expect(list.first, equals(1));
      expect(list.last, equals(5));
    });
  });
}
