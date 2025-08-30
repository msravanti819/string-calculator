// test/string_calculator_test.dart
import 'package:test/test.dart';
import '../lib/string_calculator.dart';

void main() {
  group('StringCalculator', () {
    late StringCalculator calculator;

    setUp(() {
      calculator = StringCalculator();
    });

    group('Basic functionality', () {
      test('should return 0 for empty string', () {
        expect(calculator.add(''), equals(0));
      });

      test('should return the number itself for single number', () {
        expect(calculator.add('1'), equals(1));
        expect(calculator.add('5'), equals(5));
      });

      test('should return sum for two numbers', () {
        expect(calculator.add('1,2'), equals(3));
        expect(calculator.add('5,7'), equals(12));
      });
    });

    group('Unknown amount of numbers', () {
      test('should handle multiple numbers', () {
        expect(calculator.add('4,5,6'), equals(15));
        expect(calculator.add('1,2,3,4,7'), equals(17));
      });
    });

    group('New lines between numbers', () {
      test('should handle new lines instead of commas', () {
        expect(calculator.add('1\n2,3'), equals(6));
      });

      test('should handle mix of new lines and commas', () {
        expect(calculator.add('1\n2\n3'), equals(6));
        expect(calculator.add('1,2\n3,4'), equals(10));
      });
    });

    group('Different delimiters', () {
      test('should support custom delimiter', () {
        expect(calculator.add('//;\n1;2'), equals(3));
        expect(calculator.add('//|\n1|2|3'), equals(6));
      });

      test('should support custom delimiter with existing scenarios', () {
        // Should still work with default delimiters
        expect(calculator.add('1,2'), equals(3));
        expect(calculator.add('1\n2'), equals(3));

        // Custom delimiter
        expect(calculator.add('//*\n1*2*3'), equals(6));
      });
    });

    group('Negative numbers', () {
      test('should throw exception for single negative number', () {
        expect(
              () => calculator.add('-1'),
          throwsA(isA<ArgumentError>()
              .having((e) => e.message, 'message', contains('negatives not allowed'))
              .having((e) => e.message, 'message', contains('-1'))),
        );
      });

      test('should throw exception for multiple negative numbers', () {
        expect(
              () => calculator.add('2,-4,3,-5'),
          throwsA(isA<ArgumentError>()
              .having((e) => e.message, 'message', contains('negatives not allowed'))
              .having((e) => e.message, 'message', contains('-4'))
              .having((e) => e.message, 'message', contains('-5'))),
        );
      });

      test('should show all negatives in exception message', () {
        expect(
              () => calculator.add('-1,-2,-3'),
          throwsA(isA<ArgumentError>()
              .having((e) => e.message, 'message', 'negatives not allowed: -1, -2, -3')),
        );
      });
    });

    group('GetCalledCount', () {
      test('should return 0 when Add has not been called', () {
        expect(calculator.getCalledCount(), equals(0));
      });

      test('should return 1 after Add is called once', () {
        calculator.add('1');
        expect(calculator.getCalledCount(), equals(1));
      });

      test('should increment count each time Add is called', () {
        calculator.add('1');
        calculator.add('2');
        calculator.add('3');
        expect(calculator.getCalledCount(), equals(3));
      });

      test('should increment count even when exception is thrown', () {
        try {
          calculator.add('-1');
        } catch (e) {
          // Expected exception
        }
        expect(calculator.getCalledCount(), equals(1));
      });
    });

    group('Numbers bigger than 1000', () {
      test('should ignore numbers bigger than 1000', () {
        expect(calculator.add('2,1001'), equals(2));
        expect(calculator.add('1000,1001,2'), equals(1002));
      });

      test('should include numbers equal to 1000', () {
        expect(calculator.add('2,1000'), equals(1002));
      });
    });
  });
}