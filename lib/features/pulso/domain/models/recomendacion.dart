import 'package:pulso/features/pulso/domain/models/modelos.dart';

class Recomendacion {
  const Recomendacion({
    required this.titulo,
    required this.instrucciones,
    required this.motivo,
    required this.duracion,
    required this.energia,
    required this.intenciones,
  });

  final String titulo;
  final String instrucciones;
  final String motivo;
  final DuracionPausa duracion;
  final NivelEnergia energia;
  final List<IntencionPausa> intenciones;
}
