import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lab10/main.dart';

import 'capture.dart';

void main() {
  testWidgets('Повернення через Ok, Cancel та системну кнопку', (t) async {
    await mount(t, const PreviewApp());
    await t.enterText(find.byType(TextField), 'Demo');
    t.widget<Slider>(find.byType(Slider)).onChanged!(35);
    await t.pumpAndSettle();
    await snap(t, '10edit');
    for (int i = 0; i < 3; i++) {
      await press(t, find.text('Preview'));
      expect(t.widget<Text>(find.text('Demo')).style!.fontSize, 35);
      if (i == 0) await snap(t, '10preview');
      if (i < 2) {
        await press(t, find.text(i == 0 ? 'Ok' : 'Cancel'));
      } else {
        await t.binding.handlePopRoute();
        await t.pumpAndSettle();
      }
      expect(
        find.text(
          ['Cool!', 'Let’s try something else', "Don't know what to say"][i],
        ),
        findsOneWidget,
      );
      await snap(t, '10dialog$i');
      await press(t, find.text('OK'));
    }
  });
}
