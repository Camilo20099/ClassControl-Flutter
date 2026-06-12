import 'package:classcontrol_flutter/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renderiza pantalla de login', (tester) async {
    await tester.pumpWidget(const ClassControlApp());
    expect(find.text('ClassControl'), findsOneWidget);
    expect(find.text('Ingresar'), findsOneWidget);
  });
}
