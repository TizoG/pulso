import 'package:flutter/material.dart';
import 'package:pulso/presentation/theme/pulso_colors.dart';

class GrupoPregunta extends StatelessWidget {
  const GrupoPregunta({
    super.key,
    required this.pregunta,
    required this.opciones,
    this.respuesta,
    required this.alElegirOpcion,
  });

  final String pregunta;
  final List<String> opciones;
  final int? respuesta;
  final ValueChanged<int> alElegirOpcion;

  @override
  Widget build(BuildContext context) {
    final TextTheme textos = Theme.of(context).textTheme;
    final List<Widget> elementos = List<Widget>.generate(opciones.length, (
      int indice,
    ) {
      final String opcion = opciones[indice];
      return ChoiceChip(
        label: Text(opcion),
        labelStyle: textos.labelLarge,
        selected: indice == respuesta,
        showCheckmark: false,
        color: WidgetStateProperty.resolveWith<Color>((
          Set<WidgetState> estados,
        ) {
          if (estados.contains(WidgetState.disabled) ||
              estados.contains(WidgetState.hovered)) {
            return recommendationIconBackground;
          }
          if (estados.contains(WidgetState.selected) ||
              estados.contains(WidgetState.pressed)) {
            return chipSelectedBackground;
          }
          return surface;
        }),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        shape: const StadiumBorder(),
        side: WidgetStateBorderSide.resolveWith((Set<WidgetState> estados) {
          if (estados.contains(WidgetState.focused)) {
            return const BorderSide(color: focusRing, width: 2);
          }
          if (estados.contains(WidgetState.selected)) {
            return const BorderSide(color: primary, width: 2);
          }
          if (estados.contains(WidgetState.hovered) ||
              estados.contains(WidgetState.pressed)) {
            return const BorderSide(color: primary);
          }
          return const BorderSide(color: controlBorder);
        }),
        onSelected: (bool esSeleccionado) {
          if (esSeleccionado) {
            alElegirOpcion(indice);
          }
        },
      );
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(pregunta, style: textos.titleMedium),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: elementos),
      ],
    );
  }
}
