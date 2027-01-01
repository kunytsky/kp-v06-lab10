import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

final rootKey = GlobalKey();
const output = String.fromEnvironment('KP_CAPTURE');

Future<void> mount(WidgetTester t, Widget app, {bool desktop = false}) async {
  t.view.devicePixelRatio = 1;
  t.view.physicalSize = desktop ? const Size(840, 510) : const Size(390, 780);
  addTearDown(t.view.resetPhysicalSize);
  addTearDown(t.view.resetDevicePixelRatio);
  if (output.isNotEmpty) {
    final old = debugDisableShadows;
    debugDisableShadows = false;
    addTearDown(() => debugDisableShadows = old);
    await t.runAsync(() async {
      final path =
          '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
      for (final family in ['Roboto', 'Ahem', 'Segoe UI']) {
        final loader = FontLoader(family);
        for (final weight in ['regular', 'medium', 'bold', 'black']) {
          final bytes = File('$path/roboto-$weight.ttf').readAsBytesSync();
          loader.addFont(Future.value(ByteData.view(bytes.buffer)));
        }
        await loader.load();
      }
      final icons = FontLoader('MaterialIcons');
      icons.addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
      await icons.load();
    });
  }
  await t.pumpWidget(RepaintBoundary(key: rootKey, child: app));
  await t.pumpAndSettle();
}

Future<void> waitForImage(WidgetTester t) async {
  final picture = find.byType(Image);
  expect(picture, findsOneWidget);
  final provider = t.widget<Image>(picture).image;
  final context = t.element(picture);
  await t.runAsync(
    () => precacheImage(provider, context).timeout(const Duration(seconds: 5)),
  );
  await t.pumpAndSettle();
  final rendered = t.renderObject<RenderImage>(find.byType(RawImage));
  expect(rendered.image, isNotNull);
}

Future<void> snap(WidgetTester t, String name) async {
  if (output.isEmpty) return;
  // Робот з’являється тільки у вікні з результатом.
  if (find.byType(AlertDialog).evaluate().isNotEmpty) {
    await waitForImage(t);
  }
  final b = t.renderObject<RenderRepaintBoundary>(find.byKey(rootKey));
  await t.runAsync(() async {
    final image = await b.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('$output/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
    image.dispose();
  });
}

Future<void> press(WidgetTester t, Finder finder) async {
  await t.ensureVisible(finder);
  await t.tap(finder);
  await t.pumpAndSettle();
}
