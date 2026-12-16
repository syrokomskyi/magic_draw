import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../magic_draw.dart';

part 'widgets/content.dart';

part 'events.dart';
part 'page.dart';
part 'state_enum.dart';
part 'state.dart';

class AimBloc extends Bloc<AimEvent, AimState> {
  AimBloc({required AimState state}) : super(state) {
    on<AimEvent>(_onEvent, transformer: sequential());
  }

  Future<void> _onEvent(AimEvent event, Emitter<AimState> emit) async {
    try {
      return await switch (event) {
        InitializingAimEvent e => _onInitializing(e, emit),
        SetTapEffectAimEvent e => _onSetTapEffect(e, emit),
        TapEffectAimEvent e => _onTapEffectAimEvent(e, emit),
        BuildTapEffectAimEvent e => _onBuildTapEffect(e, emit),
        RemoveTapEffectAimEvent e => _onRemoveTapEffect(e, emit),
        WaitingAimEvent e => _onWaiting(e, emit),

        // unsupported event
        AimEvent e => throw UnsupportedError('$e'),
      };
    } catch (ex) {
      add(const WaitingAimEvent());
      rethrow;
    }
  }

  Future<void> _onInitializing(
    InitializingAimEvent event,
    Emitter<AimState> emit,
  ) async {
    add(const WaitingAimEvent());
  }

  Future<void> _onSetTapEffect(
    SetTapEffectAimEvent event,
    Emitter<AimState> emit,
  ) async {
    emit(
      state.copyWith(
        tapEffectBuilder: event.effectBuilder,
        tapEffectDuration: event.duration,
      ),
    );
  }

  Future<void> _onTapEffectAimEvent(
    TapEffectAimEvent event,
    Emitter<AimState> emit,
  ) async {
    if (state.tapEffectBuilder == null) {
      return;
    }

    emit(
      state.copyWith(
        tapEffectPositions: [...state.tapEffectPositions, event.position],
      ),
    );
    unawaited(
      Future.delayed(state.tapEffectDuration, () {
        if (!isClosed) {
          add(const RemoveTapEffectAimEvent());
        }
      }),
    );
  }

  Future<void> _onBuildTapEffect(
    BuildTapEffectAimEvent event,
    Emitter<AimState> emit,
  ) async {
    emit(
      state.copyWith(
        tapEffectWidgets: [...state.tapEffectWidgets, event.widget],
      ),
    );
  }

  Future<void> _onRemoveTapEffect(
    RemoveTapEffectAimEvent event,
    Emitter<AimState> emit,
  ) async {
    final positions = List<Offset>.of(state.tapEffectPositions);
    final widgets = List<Widget>.of(state.tapEffectWidgets);
    if (positions.isNotEmpty) {
      positions.removeAt(0);
    }
    if (widgets.isNotEmpty) {
      widgets.removeAt(0);
    }
    if (positions.length == state.tapEffectPositions.length &&
        widgets.length == state.tapEffectWidgets.length) {
      return;
    }

    emit(
      state.copyWith(tapEffectPositions: positions, tapEffectWidgets: widgets),
    );
  }

  Future<void> _onWaiting(WaitingAimEvent event, Emitter<AimState> emit) async {
    emit(state.copyWith(state: AimStateEnum.waiting));
  }
}
