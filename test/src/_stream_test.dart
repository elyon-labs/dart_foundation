import 'package:dart_foundation/src/_stream.dart';
import 'package:rxdart/rxdart.dart';
import 'package:test/test.dart';

void main() {
  group('ValueStreamX', () {
    group('nextValue', () {
      test('returns current value when hasValue is true', () async {
        final subject = BehaviorSubject<int>.seeded(42);
        final result = await subject.nextValue();
        expect(result, 42);
        await subject.close();
      });

      test('waits for first value when hasValue is false', () async {
        final subject = BehaviorSubject<int>();

        final futureResult = subject.nextValue();
        subject.add(100);

        final result = await futureResult;
        expect(result, 100);
        await subject.close();
      });

      test('returns immediately for seeded BehaviorSubject', () async {
        final subject = BehaviorSubject<int>.seeded(5);
        final result = await subject.nextValue();
        expect(result, 5);
        await subject.close();
      });
    });

    group('nextValueWhere', () {
      test('returns current value when hasValue is true and test passes', () async {
        final subject = BehaviorSubject<int>.seeded(42);
        final result = await subject.nextValueWhere((value) => value > 40);
        expect(result, 42);
        await subject.close();
      });

      test('waits for matching value when current value does not pass test', () async {
        final subject = BehaviorSubject<int>.seeded(10);

        final futureResult = subject.nextValueWhere((value) => value > 50);
        subject.add(30);
        subject.add(60);

        final result = await futureResult;
        expect(result, 60);
        await subject.close();
      });

      test('waits for first matching value when hasValue is false', () async {
        final subject = BehaviorSubject<int>();

        final futureResult = subject.nextValueWhere((value) => value.isEven);
        subject.add(1);
        subject.add(3);
        subject.add(4);

        final result = await futureResult;
        expect(result, 4);
        await subject.close();
      });

      test('returns immediately when seeded value matches predicate', () async {
        final subject = BehaviorSubject<String>.seeded('hello');
        final result = await subject.nextValueWhere((value) => value.startsWith('h'));
        expect(result, 'hello');
        await subject.close();
      });

      test('works with complex predicates', () async {
        final subject = BehaviorSubject<Map<String, int>>.seeded({'a': 1, 'b': 2});

        final futureResult = subject.nextValueWhere((value) => value['c'] != null);
        subject.add({'a': 1, 'b': 2, 'c': 3});

        final result = await futureResult;
        expect(result, {'a': 1, 'b': 2, 'c': 3});
        await subject.close();
      });
    });
  });
}
