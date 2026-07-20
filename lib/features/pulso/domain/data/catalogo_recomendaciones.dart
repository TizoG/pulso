import 'package:pulso/features/pulso/domain/models/modelos.dart';
import 'package:pulso/features/pulso/domain/models/recomendacion.dart';

final List<Recomendacion> recomendaciones = <Recomendacion>[
  Recomendacion(
    titulo: "titulo",
    instrucciones: "instrucciones",
    motivo: "motivo",
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.baja,
    intenciones: [IntencionPausa.activar, IntencionPausa.concentrar],
  ),
  Recomendacion(
    titulo: "recomendacion 2",
    instrucciones: "instruccion 2",
    motivo: "motivo 2",
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.alta,
    intenciones: [IntencionPausa.concentrar, IntencionPausa.descansar],
  ),
  Recomendacion(
    titulo: "recomendacion 3",
    instrucciones: "instruccion 3",
    motivo: "motivo 3",
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.media,
    intenciones: [IntencionPausa.concentrar, IntencionPausa.descansar],
  ),
];

final Recomendacion porDefecto = Recomendacion(
  titulo: "recomendacion 1",
  instrucciones: "instruccion 1",
  motivo: "motivo 1",
  duracion: DuracionPausa.dosMinutos,
  energia: NivelEnergia.baja,
  intenciones: [IntencionPausa.concentrar],
);
