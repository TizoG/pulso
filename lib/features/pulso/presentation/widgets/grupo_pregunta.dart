import 'package:flutter/material.dart';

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
    final List<Widget> elementos = List<Widget>.generate(opciones.length, (
      int indice,
    ) {
      final String opcion = opciones[indice];
      return ChoiceChip(
        label: Text(opcion),
        selected: indice == respuesta,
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
        Text(pregunta),
        SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: elementos),
      ],
    );
  }
}
