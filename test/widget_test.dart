import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pulso/app/aplicacion_pulso.dart';
import 'package:pulso/features/pulso/domain/data/catalogo_recomendaciones.dart';
import 'package:pulso/features/pulso/presentation/widgets/cabecera_pulso.dart';
import 'package:pulso/features/pulso/presentation/widgets/grupo_pregunta.dart';
import 'package:pulso/features/pulso/presentation/widgets/tarjeta_recomendacion.dart';
import 'package:pulso/presentation/theme/pulso_colors.dart';
import 'package:pulso/presentation/theme/pulso_theme.dart';

void main() {
  Future<void> cargarPulso(
    WidgetTester tester, {
    required double ancho,
    double alto = 1000,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = Size(ancho, alto);
    await tester.pumpWidget(const AppPulso());
    await tester.pump();
  }

  testWidgets('Pulso muestra su estado inicial', (WidgetTester tester) async {
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const AppPulso());

    expect(find.text('Elige tus preferencias'), findsOneWidget);
    expect(find.text('Te faltan 3 preguntas por responder'), findsOneWidget);
    expect(find.text('Ver otra idea'), findsOneWidget);
  });

  testWidgets('320 px no desborda y usa el título compacto 28/36', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.reset);
    await cargarPulso(tester, ancho: 320, alto: 800);

    final Text titulo = tester.widget<Text>(
      find.text('Una pausa breve para este momento'),
    );
    expect(titulo.style?.fontSize, 28);
    expect(titulo.style?.height, 36 / 28);
    expect(tester.takeException(), isNull);
  });

  testWidgets('390 px deja 358 para la tarjeta y 318 para su botón', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.reset);
    await cargarPulso(tester, ancho: 390);

    expect(tester.getSize(find.byType(TarjetaRecomendacion)).width, 358);
    expect(tester.getSize(find.byType(FilledButton)).width, 318);
    expect(
      tester.getSize(find.byType(ChoiceChip).first).height,
      greaterThanOrEqualTo(44),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('la etiqueta larga del botón crece con el texto ampliado', (
    WidgetTester tester,
  ) async {
    addTearDown(() {
      tester.platformDispatcher.clearTextScaleFactorTestValue();
      tester.view.reset();
    });
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 600);

    await tester.pumpWidget(
      MaterialApp(
        theme: crearTemaPulso(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TarjetaRecomendacion(
                estado: EstadoTarjetaRecomendacion.resultado,
                recomendacion: recomendaciones.first,
                preguntasPendientes: 0,
                alPedirOtra: null,
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.text('Una única idea disponible'), findsOneWidget);
    expect(
      tester.getSize(find.byType(FilledButton)).height,
      greaterThanOrEqualTo(48),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('768 px centra el contenido y lo limita a 560', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.reset);
    await cargarPulso(tester, ancho: 768, alto: 1024);

    final Finder cabecera = find.byType(CabeceraPulso);
    expect(tester.getSize(cabecera).width, 560);
    expect(tester.getTopLeft(cabecera).dx, 104);
    expect(tester.getSize(find.byType(TarjetaRecomendacion)).width, 560);
    expect(tester.takeException(), isNull);
  });

  testWidgets('1200 px distribuye formulario y tarjeta en columnas de 448', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.reset);
    await cargarPulso(tester, ancho: 1200, alto: 900);

    final Finder primerGrupo = find.byType(GrupoPregunta).first;
    final Finder tarjeta = find.byType(TarjetaRecomendacion);
    expect(tester.getSize(find.byType(CabeceraPulso)).width, 960);
    expect(tester.getSize(primerGrupo).width, 448);
    expect(tester.getSize(tarjeta).width, 448);
    expect(tester.getTopLeft(primerGrupo).dx, 120);
    expect(tester.getTopLeft(tarjeta).dx, 632);
    expect(tester.getTopLeft(primerGrupo).dy, tester.getTopLeft(tarjeta).dy);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'texto ampliado mantiene el contenido accesible mediante scroll',
    (WidgetTester tester) async {
      addTearDown(() {
        tester.platformDispatcher.clearTextScaleFactorTestValue();
        tester.view.reset();
      });
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      await cargarPulso(tester, ancho: 320, alto: 600);

      await tester.scrollUntilVisible(
        find.text('Ver otra idea'),
        300,
        scrollable: find.byType(Scrollable),
      );
      expect(find.text('Ver otra idea'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('chips y botón definen un foco azul visible', (
    WidgetTester tester,
  ) async {
    addTearDown(tester.view.reset);
    await cargarPulso(tester, ancho: 390);

    final ChoiceChip chip = tester.widget<ChoiceChip>(
      find.byType(ChoiceChip).first,
    );
    final FilledButton boton = tester.widget<FilledButton>(
      find.byType(FilledButton),
    );
    final WidgetStateBorderSide bordeChip = chip.side! as WidgetStateBorderSide;
    expect(
      chip.color?.resolve(<WidgetState>{WidgetState.selected}),
      chipSelectedBackground,
    );
    expect(
      bordeChip.resolve(<WidgetState>{WidgetState.selected}),
      const BorderSide(color: primary, width: 2),
    );
    expect(
      bordeChip.resolve(<WidgetState>{WidgetState.focused}),
      const BorderSide(color: focusRing, width: 2),
    );
    expect(
      boton.style?.side?.resolve(<WidgetState>{WidgetState.focused}),
      const BorderSide(color: focusRing, width: 2),
    );
  });
}
