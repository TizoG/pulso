import 'package:flutter_test/flutter_test.dart';
import 'package:pulso/app/aplicacion_pulso.dart';

void main() {
  testWidgets('Pulso muestra su estado inicial', (WidgetTester tester) async {
    await tester.pumpWidget(const AppPulso());

    expect(find.text('Elige tus preferencias'), findsOneWidget);
    expect(find.text('Te faltan 3 preguntas por responder'), findsOneWidget);
    expect(find.text('Ver otra idea'), findsOneWidget);
  });
}
