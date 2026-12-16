import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

  testWidgets('Aim tap effects are removed after their lifetime', (
    tester,
  ) async {
    final bloc = AimBloc(state: const AimState());
    addTearDown(bloc.close);
    bloc.add(
      SetTapEffectAimEvent(
        effectBuilder: ({required context}) => const SizedBox(),
      ),
    );
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: BlocProvider.value(value: bloc, child: const AimContent()),
        ),
      ),
    );

    bloc.add(const TapEffectAimEvent(position: Offset(10, 20)));
    await tester.pump();
    await tester.pump();
    expect(bloc.state.tapEffectWidgets, isNotEmpty);

    await tester.pump(const Duration(seconds: 2));

    expect(bloc.state.tapEffectPositions, isEmpty);
    expect(bloc.state.tapEffectWidgets, isEmpty);
  });

  testWidgets('Rapid aim taps build once each and expire', (tester) async {
    final bloc = AimBloc(state: const AimState());
    addTearDown(bloc.close);
    bloc.add(
      SetTapEffectAimEvent(
        effectBuilder: ({required context}) => const SizedBox(),
      ),
    );
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: BlocProvider.value(value: bloc, child: const AimContent()),
        ),
      ),
    );

    bloc
      ..add(const TapEffectAimEvent(position: Offset(10, 20)))
      ..add(const TapEffectAimEvent(position: Offset(30, 40)));
    await tester.pump();
    await tester.pump();
    await tester.pump();

    expect(bloc.state.tapEffectPositions, hasLength(2));
    expect(bloc.state.tapEffectWidgets, hasLength(2));

    await tester.pump(const Duration(seconds: 2));

    expect(bloc.state.tapEffectPositions, isEmpty);
    expect(bloc.state.tapEffectWidgets, isEmpty);
  });
}
