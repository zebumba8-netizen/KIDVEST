import 'package:flutter_test/flutter_test.dart';
import 'package:kidvest/main.dart';
void main() {
  testWidgets('KIDVEST loads', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.textContaining('KIDVEST'), findsWidgets);
  });
}