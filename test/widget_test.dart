import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:wesynd_mobile/main.dart';

void main() {
  testWidgets('brand theme uses midnight background and Lora', (tester) async {
    await tester.pumpWidget(const WesyndApp());

    final theme = tester.widget<MaterialApp>(find.byType(MaterialApp)).theme!;
    expect(theme.scaffoldBackgroundColor, const Color(0xFF0A1245));
    expect(theme.textTheme.bodyMedium?.fontFamily, 'Lora');
  });

  testWidgets('syndic dashboard shows the residence overview', (tester) async {
    await tester.pumpWidget(const WesyndApp());

    expect(find.textContaining('👋'), findsOneWidget);
    expect(find.text('Appartements'), findsOneWidget);
    expect(find.text('À régulariser'), findsOneWidget);
    expect(find.text('Saisir un paiement'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Derniers paiements'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Derniers paiements'), findsOneWidget);
  });

  testWidgets('syndic confirms a payment and prepares a WhatsApp receipt', (
    tester,
  ) async {
    await tester.pumpWidget(const WesyndApp());

    await tester.tap(find.text('Résidents'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Enregistrer un paiement').first);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, '1200');
    await tester.tap(find.text('Confirmer le paiement'));
    await tester.pumpAndSettle();

    expect(find.text('Reçu prêt pour WhatsApp'), findsOneWidget);
    expect(find.textContaining('REÇU DE PAIEMENT CONFIRMÉ'), findsOneWidget);
    expect(find.textContaining('Montant : 1200 DH'), findsOneWidget);
    expect(find.text('Ouvrir WhatsApp'), findsOneWidget);
    expect(
      find.textContaining('Le message n’est pas envoyé automatiquement'),
      findsOneWidget,
    );
  });

  testWidgets('dashboard shortcut opens the charge form', (tester) async {
    await tester.pumpWidget(const WesyndApp());
    await tester.tap(find.text('Ajouter une charge'));
    await tester.pumpAndSettle();

    expect(find.text('Ajouter une dépense'), findsOneWidget);
    expect(find.text('Libellé'), findsOneWidget);
    expect(find.text('Montant'), findsOneWidget);
  });

  testWidgets('resident list keeps its payment action usable on a phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const WesyndApp());
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Résidents'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text('Paiement').first);
    await tester.tap(find.text('Paiement').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Montant reçu'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
