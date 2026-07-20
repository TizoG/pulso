import 'package:flutter/material.dart';
import 'package:pulso/features/pulso/domain/data/catalogo_recomendaciones.dart';
import 'package:pulso/features/pulso/domain/models/modelos.dart';
import 'package:pulso/features/pulso/presentation/widgets/grupo_pregunta.dart';
import 'package:pulso/features/pulso/presentation/widgets/tarjeta_recomendacion.dart';

class PantallaPulso extends StatelessWidget {
  const PantallaPulso({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> etiquetas = duracionPausa.map((DuracionPausa duracion) {
      return duracionSeleccionada(duracion);
    }).toList();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 24, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Cabecera"),
              SizedBox(height: 32),

              GrupoPregunta(
                pregunta: "¿Cuanto tiempo disponible tienes?",
                opciones: etiquetas,
                alElegirOpcion: (int indice) {
                  debugPrint("Opcion elegida $indice");
                },
              ),

              SizedBox(height: 32),
              TarjetaRecomendacion(
                estado: EstadoTarjetaRecomendacion.respaldo,
                recomendacion: porDefecto,
                preguntasPendientes: 0,
                alPedirOtra: () {
                  debugPrint("La pantalla recibio la peticion de otra idea");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
