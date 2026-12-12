import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shop/main.dart';
import 'package:shop/models/book.dart';
import 'package:shop/models/cart.dart';

/// Run: flutter test test/screenshot_test.dart
/// Generates real Flutter-rendered screenshots in the repository root.
void main() {
  testWidgets('capture both required practice screenshots', (tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final captureKey = GlobalKey();
    final cart = Cart();
    addTearDown(cart.dispose);
    cart.add(books[0]);
    cart.add(books[1]);

    await tester.pumpWidget(
      RepaintBoundary(
        key: captureKey,
        child: ChangeNotifierProvider<Cart>.value(
          value: cart,
          child: const Shell(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    expect(find.text('Added'), findsNWidgets(2));
    await _saveCapture(tester, captureKey, 'screenshot_books.png');

    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();
    cart.increment(books[0]);
    await tester.pumpAndSettle();
    expect(find.text('×2'), findsOneWidget);
    expect(find.text('11500 ₸'), findsOneWidget);
    await _saveCapture(tester, captureKey, 'screenshot_cart.png');
  });
}

Future<void> _saveCapture(
  WidgetTester tester,
  GlobalKey key,
  String filename,
) async {
  final boundary = tester.renderObject<RenderRepaintBoundary>(find.byKey(key));
  final image = await boundary.toImage(pixelRatio: 2);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  if (bytes == null) throw StateError('Could not render screenshot');
  await File(filename).writeAsBytes(bytes.buffer.asUint8List());
  image.dispose();
}
