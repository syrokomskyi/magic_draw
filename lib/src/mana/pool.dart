part of 'bloc.dart';

/// The pool with predefined cells with widgets.
class ManaPool extends Equatable {
  ManaPool({
    int? size,
    List<SphereData?>? data,
  })  : assert(size != null || data != null,
            'Should be defined `size` or `data`.'),
        assert((size ?? data?.length ?? 0) > 0,
            'Should be positive `size` or non-empty `data`.'),
        assert(size == null || data == null || size >= data.length),
        data = List<SphereData?>.unmodifiable(
          List<SphereData?>.generate(
            size ?? data!.length,
            (index) => index < (data?.length ?? 0) ? data![index] : null,
          ),
        );

  /// Copy resized with [newSize].
  ManaPool resized(int newSize) =>
      ManaPool(size: newSize, data: data.take(newSize).toList());

  /// Copy refilled with [newData].
  ManaPool refilled(List<SphereData?> newData) =>
      ManaPool(size: max(newData.length, size), data: newData);

  final List<SphereData?> data;

  int get size => data.length;

  List<SphereData> filledData({bool shuffle = true}) {
    final r = [
      for (final d in data)
        if (d != null) d
    ];
    if (shuffle) {
      r.shuffle();
    }

    return r;
  }

  /// Fully empty.
  bool get isEmpty => filledCells().isEmpty;

  /// Fully filled.
  bool get isFilled => freeCells().isEmpty;

  /// Returns `-1` if all cells are empty.
  int filledCell({bool random = true}) {
    final filled = filledCells(shuffle: false);
    if (filled.isEmpty) {
      return -1;
    }

    if (random) {
      filled.shuffle();
    }

    return filled.first;
  }

  /// See [freeCell].
  List<int> filledCells({bool shuffle = true}) {
    final r = <int>[];
    for (var i = 0; i < data.length; ++i) {
      if (data[i] != null) {
        r.add(i);
      }
    }
    if (shuffle) {
      r.shuffle();
    }

    return r;
  }

  /// Returns `-1` if all cells are filled.
  int freeCell({bool random = true}) {
    final free = freeCells(shuffle: false);
    if (free.isEmpty) {
      return -1;
    }

    if (random) {
      free.shuffle();
    }

    return free.first;
  }

  /// See [filledCell].
  List<int> freeCells({bool shuffle = true}) {
    final r = <int>[];
    for (var i = 0; i < data.length; ++i) {
      if (data[i] == null) {
        r.add(i);
      }
    }
    if (shuffle) {
      r.shuffle();
    }

    return r;
  }

  @override
  List<Object?> get props => [size, data];
}
