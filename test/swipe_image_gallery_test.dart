import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:swipe_image_gallery/swipe_image_gallery.dart';

void main() {
  testWidgets('pages swipe and the Material overlay can close the gallery', (
    tester,
  ) async {
    final overlays = StreamController<Widget>();
    addTearDown(overlays.close);
    await tester.pumpWidget(const MaterialApp(home: Text('Home')));
    final result = SwipeImageGallery<bool>(
      context: tester.element(find.text('Home')),
      hideStatusBar: false,
      children: const [
        Center(child: Text('First')),
        Center(child: Text('Second')),
      ],
      overlayController: overlays,
      initialOverlay: Align(
        alignment: Alignment.topRight,
        child: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context, true),
          ),
        ),
      ),
    ).show();
    await tester.pumpAndSettle();
    expect(find.text('First'), findsOneWidget);
    await tester.drag(find.byType(PageView), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Second'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(PageView), findsNothing);
    expect(await result, isTrue);
  });
}
