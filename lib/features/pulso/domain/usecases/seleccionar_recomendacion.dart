import 'package:pulso/features/pulso/domain/data/catalogo_recomendaciones.dart';
import 'package:pulso/features/pulso/domain/models/modelos.dart';
import 'package:pulso/features/pulso/domain/models/recomendacion.dart';

Recomendacion seleccionarRecomendacion(
  DuracionPausa duracion,
  NivelEnergia energia,
  IntencionPausa intencion,
  List<Recomendacion> recomendaciones,
) {
  final List<Recomendacion> compatibles = obtenerRecomendacionesCompatibles(
    duracion,
    energia,
    intencion,
    recomendaciones,
  );

  if (compatibles.isNotEmpty) {
    return compatibles.first;
  }
  return porDefecto;
}

List<Recomendacion> obtenerRecomendacionesCompatibles(
  DuracionPausa duracion,
  NivelEnergia energia,
  IntencionPausa intencion,
  List<Recomendacion> catalogo,
) {
  final List<Recomendacion> compatibles = <Recomendacion>[];

  for (Recomendacion recomendacion in catalogo) {
    if (recomendacion.duracion == duracion &&
        recomendacion.energia == energia &&
        recomendacion.intenciones.contains(intencion)) {
      compatibles.add(recomendacion);
    }
  }
  return compatibles;
}
