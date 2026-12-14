import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Sphere image asset is packaged with magic_draw', () async {
    final bytes = await rootBundle.load(
      'packages/magic_draw/assets/images/spheres/blue.webp',
    );

    expect(bytes.lengthInBytes, greaterThan(0));
  });
}
