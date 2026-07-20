enum DuracionPausa { dosMinutos, cincoMinutos, diezMinutos }

final List<DuracionPausa> duracionPausa = <DuracionPausa>[
  DuracionPausa.dosMinutos,
  DuracionPausa.cincoMinutos,
  DuracionPausa.diezMinutos,
];

DuracionPausa? duracionPausaSeleccionada;

String duracionSeleccionada(DuracionPausa duracion) {
  switch (duracion) {
    case DuracionPausa.dosMinutos:
      return "2 Minutos";
    case DuracionPausa.cincoMinutos:
      return "5 Minutos";
    case DuracionPausa.diezMinutos:
      return "10 Minutos";
  }
}

enum NivelEnergia { baja, media, alta }

final List<NivelEnergia> nivelEnergia = <NivelEnergia>[
  NivelEnergia.baja,
  NivelEnergia.media,
  NivelEnergia.alta,
];

NivelEnergia? nivelEnergiaSeleccionado;

String energiaSeleccionada(NivelEnergia energia) {
  switch (energia) {
    case NivelEnergia.baja:
      return "Baja";
    case NivelEnergia.media:
      return "Media";
    case NivelEnergia.alta:
      return "Alta";
  }
}

enum IntencionPausa { activar, concentrar, descansar }

final List<IntencionPausa> intencionPausa = <IntencionPausa>[
  IntencionPausa.activar,
  IntencionPausa.concentrar,
  IntencionPausa.descansar,
];

IntencionPausa? intencionPausaSeleccionada;

String intencionSeleccionada(IntencionPausa intencion) {
  switch (intencion) {
    case IntencionPausa.activar:
      return "Activar";
    case IntencionPausa.concentrar:
      return "Concentrar";
    case IntencionPausa.descansar:
      return "Descansar";
  }
}
