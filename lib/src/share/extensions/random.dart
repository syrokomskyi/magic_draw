part of '../share.dart';

/// [min; max)
int randomIntRange(int min, int max) => min + _random.nextInt(max - min);

final _random = Random();
