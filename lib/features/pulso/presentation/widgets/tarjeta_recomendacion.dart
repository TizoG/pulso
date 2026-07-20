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
    final Recomendacion? recomendacionActual = recomendacion;
    final bool muestraResultado =
        estado == EstadoTarjetaRecomendacion.resultado ||
        estado == EstadoTarjetaRecomendacion.respaldo;

    final String tituloVisible;
    final String duracionVisible;
    final String instruccionesVisibles;
    final String motivoVisible;

    if (muestraResultado && recomendacionActual != null) {
      tituloVisible = recomendacionActual.titulo;
      duracionVisible = duracionSeleccionada(recomendacionActual.duracion);
      instruccionesVisibles = recomendacionActual.instrucciones;
      motivoVisible = recomendacionActual.motivo;
    } else {
      tituloVisible = "Titulo temporal";
      duracionVisible = "Duración temporal";
      instruccionesVisibles = "Instrucciones temporales";
      motivoVisible = "Motivo temporal";
    }
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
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
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tituloVisible,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      duracionVisible,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            instruccionesVisibles,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: textPrimary,
            ),
          ),
          SizedBox(height: 12),
          Text(
            motivoVisible,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: textSecondary,
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton(
              onPressed: alPedirOtra,
              style: FilledButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: onPrimary,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontSize: 14,
                  height: 20 / 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              child: Text("Ver otra idea"),
            ),
          ),
        ],
      ),
    );
  }
}
