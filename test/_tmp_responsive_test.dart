import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pulso/app/aplicacion_pulso.dart';
import 'package:pulso/features/pulso/presentation/widgets/tarjeta_recomendacion.dart';

void main() {
  Future<double> anchoTarjeta(
    WidgetTester tester,
    double anchoPantalla,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(anchoPantalla, 1000);
    await tester.pumpWidget(const AppPulso());
    await tester.pump();
    return tester.getSize(find.byType(TarjetaRecomendacion)).width;
  }

  testWidgets('móvil usa el ancho disponible menos el padding', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.reset);
    expect(await anchoTarjeta(tester, 390), 358);
  });

  testWidgets('tablet limita y centra el contenido a 560', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.reset);
    expect(await anchoTarjeta(tester, 768), 560);
  });
}
