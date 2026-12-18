import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_strimlesson_4mm/main.dart';

void main() {
  testWidgets('Переход по экранам onboarding', (tester) async {
    await tester.pumpWidget(MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Все задачи в одном месте'), findsOneWidget);
    await tester.tap(find.text('Далее'));
    await tester.pumpAndSettle();
    expect(find.text('Отмечайте выполненное'), findsOneWidget);

    await tester.tap(find.text('Пропустить'));
    await tester.pumpAndSettle();
    expect(find.text('Начните планировать'), findsOneWidget);

    await tester.tap(find.text('Начать'));
    await tester.pumpAndSettle();
    expect(find.text('Главная'), findsOneWidget);
  });
}
