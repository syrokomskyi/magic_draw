import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../share/share.dart';

part 'widgets/content.dart';

part 'events.dart';
part 'page.dart';
part 'state_enum.dart';
part 'state.dart';

const _pathMoveDuration = Duration(milliseconds: 1200);
const _pathFadeDuration = Duration(milliseconds: 600);
const _pathEffectLifetime = Duration(milliseconds: 1800);

class PathBloc extends Bloc<PathEvent, PathState> {
  PathBloc({
    required PathState state,
  }) : super(state) {
    on<PathEvent>(
      _onEvent,
      transformer: sequential(),
    );
  }

  Future<void> _onEvent(
    PathEvent event,
    Emitter<PathState> emit,
  ) async {
    try {
      return await switch (event) {
        InitializingPathEvent e => _onInitializing(e, emit),
        ConstructPathEvent e => _onConstruct(e, emit),
        CompletePathEvent e => _onComplete(e, emit),
        WaitingPathEvent e => _onWaiting(e, emit),

        // unsupported event
        PathEvent e => throw UnsupportedError('$e'),
      };
    } catch (ex) {
      add(const WaitingPathEvent());
      rethrow;
    }
  }

  Future<void> _onInitializing(
    InitializingPathEvent event,
    Emitter<PathState> emit,
  ) async {
    add(const WaitingPathEvent());
  }

  Future<void> _onConstruct(
    ConstructPathEvent event,
    Emitter<PathState> emit,
  ) async {
    final from = event.fromPosition;
    final to = event.toPosition;
    // final middle = to - from;
    // final path = Path()
    //   ..moveTo(from.dx, from.dy)
    //   ..quadraticBezierTo(middle.dx, middle.dy, to.dx, to.dy);
    final data = PathData(from: from, to: to, path: null);
    emit(state.copyWith(
      pathData: [...state.pathData, data],
    ));
    unawaited(Future.delayed(_pathEffectLifetime, () {
      if (!isClosed) {
        add(CompletePathEvent(data: data));
      }
    }));
  }

  Future<void> _onComplete(
    CompletePathEvent event,
    Emitter<PathState> emit,
  ) async {
    final index = state.pathData.indexOf(event.data);
    if (index == -1) {
      return;
    }

    final pathData = List<PathData>.of(state.pathData)..removeAt(index);
    emit(state.copyWith(pathData: pathData));
  }

  Future<void> _onWaiting(
    WaitingPathEvent event,
    Emitter<PathState> emit,
  ) async {
    emit(state.copyWith(state: PathStateEnum.waiting));
  }
}
