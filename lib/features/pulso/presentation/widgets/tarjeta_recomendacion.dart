import 'package:flutter/material.dart';
import 'package:pulso/features/pulso/domain/models/modelos.dart';
import 'package:pulso/features/pulso/domain/models/recomendacion.dart';
import 'package:pulso/presentation/theme/pulso_colors.dart';

enum EstadoTarjetaRecomendacion { inicial, parcial, resultado, respaldo }

class TarjetaRecomendacion extends StatelessWidget {
  const TarjetaRecomendacion({
    super.key,
    required this.estado,
    required this.recomendacion,
    required this.preguntasPendientes,
    required this.alPedirOtra,
  });

  final EstadoTarjetaRecomendacion estado;
  final Recomendacion? recomendacion;
  final int preguntasPendientes;
  final VoidCallback? alPedirOtra;

  @override
  Widget build(BuildContext context) {
    final TextTheme textos = Theme.of(context).textTheme;
    final Recomendacion? recomendacionActual = recomendacion;
    final bool muestraResultado =
        estado == EstadoTarjetaRecomendacion.resultado ||
        estado == EstadoTarjetaRecomendacion.respaldo;

    final String tituloVisible;
    final String duracionVisible;
    final String instruccionesVisibles;
    final String motivoVisible;
    final String etiquetaBoton;
    final String mensajePendiente = preguntasPendientes == 1
        ? "Te falta 1 pregunta por responder"
        : "Te faltan $preguntasPendientes preguntas por responder";

    if (estado == EstadoTarjetaRecomendacion.inicial) {
      tituloVisible = "Elige tus preferencias";
      duracionVisible = '';
      instruccionesVisibles = mensajePendiente;
      motivoVisible = '';
    } else if (estado == EstadoTarjetaRecomendacion.parcial) {
      tituloVisible = "Sigue eligiendo";
      duracionVisible = '';
      instruccionesVisibles = mensajePendiente;
      motivoVisible = '';
    } else if (muestraResultado && recomendacionActual != null) {
      tituloVisible = recomendacionActual.titulo;
      duracionVisible = duracionSeleccionada(recomendacionActual.duracion);
      instruccionesVisibles = recomendacionActual.instrucciones;
      motivoVisible = estado == EstadoTarjetaRecomendacion.respaldo
          ? "No encontramos una coincidencia exacta. "
                "${recomendacionActual.motivo}"
          : recomendacionActual.motivo;
    } else {
      tituloVisible = 'No podemos mostrar la recomendación';
      duracionVisible = '';
      instruccionesVisibles =
          'Revisa tus elecciones para obtener una nueva propuesta.';
      motivoVisible = '';
    }

    if (estado == EstadoTarjetaRecomendacion.respaldo) {
      etiquetaBoton = "Revisar tus elecciones";
    } else if (estado == EstadoTarjetaRecomendacion.resultado &&
        alPedirOtra == null) {
      etiquetaBoton = "Una única idea disponible";
    } else {
      etiquetaBoton = "Ver otra idea";
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: textPrimary.withValues(alpha: 0.08),
            offset: const Offset(0, 8),
            blurRadius: 24,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: recommendationIconBackground,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lightbulb_outline_rounded,
                  size: 24,
                  color: recommendationIconAccent,
                  semanticLabel: "Recomendación",
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tituloVisible, style: textos.titleLarge),
                    if (duracionVisible.isNotEmpty) ...<Widget>[
                      const SizedBox(height: 4),
                      Text(duracionVisible, style: textos.bodyMedium),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            instruccionesVisibles,
            style: textos.bodyLarge?.copyWith(color: textPrimary),
          ),
          if (motivoVisible.isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            Text(motivoVisible, style: textos.bodyMedium),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: alPedirOtra,
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.resolveWith<Color>((
                  Set<WidgetState> estados,
                ) {
                  if (estados.contains(WidgetState.disabled)) {
                    return primaryDisabled;
                  }
                  if (estados.contains(WidgetState.pressed)) {
                    return primaryPressed;
                  }
                  if (estados.contains(WidgetState.hovered)) {
                    return primaryHover;
                  }
                  return primary;
                }),
                foregroundColor: WidgetStateProperty.resolveWith<Color>((
                  Set<WidgetState> estados,
                ) {
                  return estados.contains(WidgetState.disabled)
                      ? onPrimaryDisabled
                      : onPrimary;
                }),
                elevation: const WidgetStatePropertyAll<double>(0),
                minimumSize: const WidgetStatePropertyAll<Size>(Size(0, 48)),
                padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                  EdgeInsets.symmetric(horizontal: 20),
                ),
                shape: WidgetStatePropertyAll<OutlinedBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                side: WidgetStateBorderSide.resolveWith((
                  Set<WidgetState> estados,
                ) {
                  return estados.contains(WidgetState.focused)
                      ? const BorderSide(color: focusRing, width: 2)
                      : BorderSide.none;
                }),
                textStyle: WidgetStatePropertyAll<TextStyle?>(
                  textos.labelLarge,
                ),
              ),
              child: Text(etiquetaBoton),
            ),
          ),
        ],
      ),
    );
  }
}
