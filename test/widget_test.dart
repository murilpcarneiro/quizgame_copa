import 'package:flutter_test/flutter_test.dart';

import 'package:quizgame_copa2026/main.dart';

void main() {
  testWidgets('Home screen shows title and start button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const QuizGameApp());

    expect(find.text('QuizGame'), findsOneWidget);
    expect(find.text('Iniciar Quiz'), findsOneWidget);
  });
}
