import 'package:developer_card/app.dart';
import 'package:developer_card/data/profile.dart';
import 'package:developer_card/screens/card_screen.dart';
import 'package:developer_card/widgets/contact_card.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('показує аватар, ім\'я та всі контакти', (tester) async {
    await tester.pumpWidget(const DeveloperCardApp());

    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.text(profileName), findsOneWidget);
    expect(find.byType(ContactCard), findsNWidgets(profileContacts.length));
  });

  testWidgets('кнопка перемикає світлу й темну тему', (tester) async {
    await tester.pumpWidget(const DeveloperCardApp());

    Brightness brightness() =>
        Theme.of(tester.element(find.byType(CardScreen))).brightness;

    final button = find.text('Змінити тему');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.light);

    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.dark);

    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(brightness(), Brightness.light);
  });
}
