import 'package:flutter_test/flutter_test.dart';
import 'package:magic_draw/magic_draw.dart';

void main() {
  testWidgets('Path effects are removed after their animation lifetime', (
    tester,
  ) async {
    final bloc = PathBloc(state: const PathState());
    addTearDown(bloc.close);

    bloc.add(
      const ConstructPathEvent(
        fromPosition: Offset(0, 100),
        toPosition: Offset(10, 20),
      ),
    );
    await tester.pump();
    expect(bloc.state.pathData, hasLength(1));

    await tester.pump(const Duration(seconds: 2));

    expect(bloc.state.pathData, isEmpty);
  });
}
