import 'package:pulso/features/pulso/domain/data/catalogo_recomendaciones.dart';
import 'package:pulso/features/pulso/domain/models/modelos.dart';
import 'package:pulso/features/pulso/domain/models/recomendacion.dart';

Recomendacion seleccionarRecomendacion(
  DuracionPausa duracion,
  NivelEnergia energia,
  IntencionPausa intencion,
  List<Recomendacion> recomendaciones,
) {
  for (Recomendacion recomendacion in recomendaciones) {
    if (recomendacion.duracion == duracion &&
        recomendacion.energia == energia &&
        recomendacion.intenciones.contains(intencion)) {
      return recomendacion;
    }
  }
  return porDefecto;
}
