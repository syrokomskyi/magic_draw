part of 'bloc.dart';

abstract class AimEvent extends Equatable {
  const AimEvent();

  @override
  List<Object?> get props => [];
}

class InitializingAimEvent extends AimEvent {
  const InitializingAimEvent();
}

class SetTapEffectAimEvent extends AimEvent {
  const SetTapEffectAimEvent({
    required this.effectBuilder,
    this.duration = defaultTapEffectDuration,
  });

  final TapEffectBuilder effectBuilder;
  final Duration duration;

  @override
  List<Object?> get props => [...super.props, effectBuilder, duration];
}

class TapEffectAimEvent extends AimEvent {
  const TapEffectAimEvent({required this.position});

  final Offset position;

  @override
  List<Object?> get props => [...super.props, position];
}

class BuildTapEffectAimEvent extends AimEvent {
  const BuildTapEffectAimEvent({required this.widget});

  final Widget widget;

  @override
  List<Object?> get props => [...super.props, widget];
}

class RemoveTapEffectAimEvent extends AimEvent {
  const RemoveTapEffectAimEvent();
}

class WaitingAimEvent extends AimEvent {
  const WaitingAimEvent();
}
