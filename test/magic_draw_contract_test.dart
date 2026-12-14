import 'package:equatable/equatable.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic_draw/magic_draw.dart';

void main() {
  test('Constructing MagicDraw does not mutate global Equatable config', () {
    final previous = EquatableConfig.stringify;
    EquatableConfig.stringify = false;
    addTearDown(() => EquatableConfig.stringify = previous);

    MagicDraw();

    expect(EquatableConfig.stringify, isFalse);
  });

  test('randomIntRange honors its documented exclusive upper bound', () {
    for (var i = 0; i < 200; ++i) {
      expect(randomIntRange(0, 1), 0);
    }
  });
}
