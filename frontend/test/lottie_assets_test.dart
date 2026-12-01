import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lottie/lottie.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // A broken file would not crash the app, AppLottie would just show its fallback icon
  for (final name in ['splash', 'empty_chat', 'empty_notifications', 'roommates', 'success']) {
    test('$name.json is a valid Lottie animation', () async {
      final bytes = await rootBundle.load('assets/lottie/$name.json');
      final composition = await LottieComposition.fromByteData(bytes);
      expect(composition.duration, greaterThan(Duration.zero));
    });
  }
}
