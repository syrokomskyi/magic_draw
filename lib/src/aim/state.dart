part of 'bloc.dart';

typedef TapEffectBuilder = Widget Function({
  required BuildContext context,
});

const defaultTapEffectDuration = Duration(milliseconds: 1200);

class AimState extends Equatable {
  const AimState({
    this.state = AimStateEnum.unspecified,
    this.tapEffectBuilder,
    this.tapEffectDuration = defaultTapEffectDuration,
    this.tapEffectPositions = const [],
    this.tapEffectWidgets = const [],
  });

  final AimStateEnum state;

  final TapEffectBuilder? tapEffectBuilder;
  final Duration tapEffectDuration;
  final List<Offset> tapEffectPositions;
  final List<Widget> tapEffectWidgets;

  AimState copyWith({
    AimStateEnum? state,
    TapEffectBuilder? tapEffectBuilder,
    Duration? tapEffectDuration,
    List<Offset>? tapEffectPositions,
    List<Widget>? tapEffectWidgets,
  }) =>
      AimState(
        state: state ?? this.state,
        tapEffectBuilder: tapEffectBuilder ?? this.tapEffectBuilder,
        tapEffectDuration: tapEffectDuration ?? this.tapEffectDuration,
        tapEffectPositions: tapEffectPositions ?? this.tapEffectPositions,
        tapEffectWidgets: tapEffectWidgets ?? this.tapEffectWidgets,
      );

  @override
  List<Object?> get props => [
        state,
        tapEffectBuilder,
        tapEffectDuration,
        tapEffectPositions,
        tapEffectWidgets,
      ];
}
