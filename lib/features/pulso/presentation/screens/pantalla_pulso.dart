import 'package:flutter/material.dart';
import 'package:pulso/features/pulso/domain/data/catalogo_recomendaciones.dart';
import 'package:pulso/features/pulso/domain/models/modelos.dart';
import 'package:pulso/features/pulso/domain/models/recomendacion.dart';
import 'package:pulso/features/pulso/domain/usecases/seleccionar_recomendacion.dart';
import 'package:pulso/features/pulso/presentation/widgets/grupo_pregunta.dart';
import 'package:pulso/features/pulso/presentation/widgets/tarjeta_recomendacion.dart';

class PantallaPulso extends StatefulWidget {
  const PantallaPulso({super.key});

  @override
  State<PantallaPulso> createState() {
    return _PantallaPulsoState();
  }
}

class _PantallaPulsoState extends State<PantallaPulso> {
  DuracionPausa? _duracionElegida;
  NivelEnergia? _energiaElegida;
  IntencionPausa? _intencionElegida;
  int _indiceAlternativa = 0;

  @override
  Widget build(BuildContext context) {
    final DuracionPausa? duracionActual = _duracionElegida;
    final NivelEnergia? energiaActual = _energiaElegida;
    final IntencionPausa? intencionActual = _intencionElegida;
    int preguntasPendientes = 0;
    final EstadoTarjetaRecomendacion estadoTarjeta;

    final int? indiceDuracionActual = duracionActual == null
        ? null
        : duracionPausa.indexOf(duracionActual);

    final int? indiceEnergiaActual = energiaActual == null
        ? null
        : nivelEnergia.indexOf(energiaActual);

    final int? indiceIntencionActual = intencionActual == null
        ? null
        : intencionPausa.indexOf(intencionActual);

    final List<String> etiquetas = duracionPausa.map((DuracionPausa duracion) {
      return duracionSeleccionada(duracion);
    }).toList();

    final List<String> etiquetasEnergia = nivelEnergia.map((
      NivelEnergia energia,
    ) {
      return energiaSeleccionada(energia);
    }).toList();

    final List<String> etiquetasIntencion = intencionPausa.map((
      IntencionPausa intencion,
    ) {
      return intencionSeleccionada(intencion);
    }).toList();

    if (duracionActual == null) {
      preguntasPendientes++;
    }

    if (energiaActual == null) {
      preguntasPendientes++;
    }

    if (intencionActual == null) {
      preguntasPendientes++;
    }

    final Recomendacion? recomendacionVisible;
    final bool respuestasCompletas = preguntasPendientes == 0;
    final List<Recomendacion> compatibles;
    if (duracionActual != null &&
        energiaActual != null &&
        intencionActual != null) {
      compatibles = obtenerRecomendacionesCompatibles(
        duracionActual,
        energiaActual,
        intencionActual,
        recomendaciones,
      );
    } else {
      compatibles = <Recomendacion>[];
    }

    if (!respuestasCompletas) {
      recomendacionVisible = null;
    } else if (compatibles.isEmpty) {
      recomendacionVisible = porDefecto;
    } else {
      recomendacionVisible = compatibles[_indiceAlternativa];
    }

    if (preguntasPendientes == 3) {
      estadoTarjeta = EstadoTarjetaRecomendacion.inicial;
    } else if (preguntasPendientes > 0) {
      estadoTarjeta = EstadoTarjetaRecomendacion.parcial;
    } else if (identical(recomendacionVisible, porDefecto)) {
      estadoTarjeta = EstadoTarjetaRecomendacion.respaldo;
    } else {
      estadoTarjeta = EstadoTarjetaRecomendacion.resultado;
    }

    final bool hayVariasAlternativas = compatibles.length > 1;

    final VoidCallback? accionOtraIdea = hayVariasAlternativas
        ? () {
            setState(() {
              _indiceAlternativa++;

              if (_indiceAlternativa >= compatibles.length) {
                _indiceAlternativa = 0;
              }
            });
          }
        : null;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final double anchoMaximoContenido = constraints.maxWidth >= 600
                ? 560
                : double.infinity;
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(16, 24, 16, 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: anchoMaximoContenido),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Cabecera"),
                      SizedBox(height: 32),

                      GrupoPregunta(
                        pregunta: "¿Cuanto tiempo disponible tienes?",
                        opciones: etiquetas,
                        respuesta: indiceDuracionActual,
                        alElegirOpcion: (int indice) {
                          setState(() {
                            _duracionElegida = duracionPausa[indice];
                            _indiceAlternativa = 0;
                          });
                        },
                      ),

                      SizedBox(height: 32),
                      GrupoPregunta(
                        pregunta: "¿Que nivel de energía tienes?",
                        opciones: etiquetasEnergia,
                        respuesta: indiceEnergiaActual,
                        alElegirOpcion: (int indice) {
                          setState(() {
                            _energiaElegida = nivelEnergia[indice];
                            _indiceAlternativa = 0;
                          });
                        },
                      ),

                      SizedBox(height: 32),
                      GrupoPregunta(
                        pregunta: "¿Que intencion tienes?",
                        opciones: etiquetasIntencion,
                        respuesta: indiceIntencionActual,
                        alElegirOpcion: (int indice) {
                          setState(() {
                            _intencionElegida = intencionPausa[indice];
                            _indiceAlternativa = 0;
                          });
                        },
                      ),

                      SizedBox(height: 32),
                      TarjetaRecomendacion(
                        estado: estadoTarjeta,
                        recomendacion: recomendacionVisible,
                        preguntasPendientes: preguntasPendientes,
                        alPedirOtra: accionOtraIdea,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
