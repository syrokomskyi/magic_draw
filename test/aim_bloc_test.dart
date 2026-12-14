import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magic_draw/magic_draw.dart';

void main() {
  test('AimBloc ignores a tap effect while no builder is installed', () async {
    final bloc = AimBloc(state: const AimState());
    addTearDown(bloc.close);

    bloc.add(const TapEffectAimEvent(position: Offset(10, 20)));
    await pumpEventQueue();

    expect(bloc.state.tapEffectPositions, isEmpty);
    expect(bloc.state.tapEffectWidgets, isEmpty);
  });
}
