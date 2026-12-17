import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:nusaleka/providers/favorite_provider.dart';
import 'package:nusaleka/screens/legend_list_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('selecting a legend opens its complete story', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => FavoriteProvider(),
        child: const MaterialApp(home: LegendListScreen()),
      ),
    );

    final readButton = find.text('Baca cerita').first;
    await tester.ensureVisible(readButton);
    await tester.tap(readButton);
    await tester.pumpAndSettle();

    expect(find.text('Pembaca Cerita'), findsOneWidget);
    expect(
      find.text(
        'Dahulu di perkampungan nelayan Pantai Air Manis, hiduplah '
        'seorang janda bernama Mande Rubayah bersama putra tunggalnya, '
        'Malin Kundang. Mereka hidup sederhana tetapi saling menyayangi. '
        'Setelah dewasa, Malin memutuskan merantau dengan menumpang kapal '
        'saudagar demi mengubah nasib.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('selecting a filtered legend opens its complete story', (
    tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => FavoriteProvider(),
        child: const MaterialApp(home: LegendListScreen()),
      ),
    );

    await tester.tap(find.text('Filter Daerah'));
    await tester.pumpAndSettle();

    final readButton = find.text('Baca cerita').first;
    await tester.ensureVisible(readButton);
    await tester.tap(readButton);
    await tester.pumpAndSettle();

    expect(find.text('Pembaca Cerita'), findsOneWidget);
    expect(
      find.text(
        'Dahulu di perkampungan nelayan Pantai Air Manis, hiduplah '
        'seorang janda bernama Mande Rubayah bersama putra tunggalnya, '
        'Malin Kundang. Mereka hidup sederhana tetapi saling menyayangi. '
        'Setelah dewasa, Malin memutuskan merantau dengan menumpang kapal '
        'saudagar demi mengubah nasib.',
      ),
      findsOneWidget,
    );
  });
}
