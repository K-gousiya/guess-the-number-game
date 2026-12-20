import 'package:flutter_test/flutter_test.dart';
import 'package:guess_number_game/main.dart';

void main() {
  testWidgets('Guess the Number app loads correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GuessGameApp());

    expect(find.text('GUESS THE NUMBER'), findsOneWidget);
    expect(find.text('YOUR ATTEMPTS'), findsOneWidget);
    expect(find.text('0 / 10'), findsOneWidget);
    expect(find.text('CHECK MY GUESS'), findsOneWidget);
    expect(find.text('NEW GAME'), findsOneWidget);
  });
}
