import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:front_colohouse/features/housing/ui/widgets/photo_gallery_screen.dart';

void main() {
  // The test environment has no network: the photos show their error icon, the gestures still work
  Widget gallery({int initialIndex = 0, ValueChanged<int>? onPageChanged}) => MaterialApp(
        home: PhotoGalleryScreen(
          urls: const ['https://example.com/1.jpg', 'https://example.com/2.jpg', 'https://example.com/3.jpg'],
          heroTags: const ['p1', 'p2', 'p3'],
          initialIndex: initialIndex,
          onPageChanged: onPageChanged,
        ),
      );

  testWidgets('opens on the given photo and swipes to the next one', (tester) async {
    final pages = <int>[];
    await tester.pumpWidget(gallery(initialIndex: 1, onPageChanged: pages.add));
    expect(find.text('2 / 3'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(-500, 0), 1500);
    await tester.pumpAndSettle();
    expect(find.text('3 / 3'), findsOneWidget);
    expect(pages, [2]);
  });

  testWidgets('double tap zooms in, a second double tap zooms back out', (tester) async {
    await tester.pumpWidget(gallery());
    double scale() => tester
        .widget<InteractiveViewer>(find.byType(InteractiveViewer).first)
        .transformationController!
        .value
        .getMaxScaleOnAxis();

    Future<void> doubleTap() async {
      final center = tester.getCenter(find.byType(InteractiveViewer).first);
      await tester.tapAt(center);
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tapAt(center);
      await tester.pumpAndSettle();
    }

    expect(scale(), 1.0);
    await doubleTap();
    expect(scale(), greaterThan(2.0));
    await doubleTap();
    expect(scale(), closeTo(1.0, 0.01));
  });

  testWidgets('the close button leaves the gallery', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => openPhotoGallery(context, urls: const ['https://example.com/1.jpg'], heroTags: const ['p1']),
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(PhotoGalleryScreen), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(PhotoGalleryScreen), findsNothing);
  });
}
