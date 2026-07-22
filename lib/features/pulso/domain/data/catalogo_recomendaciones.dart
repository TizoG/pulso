import 'package:pulso/features/pulso/domain/models/modelos.dart';
import 'package:pulso/features/pulso/domain/models/recomendacion.dart';

final List<Recomendacion> recomendaciones = <Recomendacion>[
  Recomendacion(
    titulo: 'Activación suave de dos minutos',
    instrucciones:
        'Ponte de pie, sacude brazos y piernas durante un minuto y termina con tres respiraciones profundas.',
    motivo:
        'Activa la circulación sin exigir demasiado y ayuda a recuperar atención rápidamente.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Respiración lenta 4-6',
    instrucciones:
        'Inhala durante cuatro segundos y exhala durante seis. Repite el ciclo durante dos minutos.',
    motivo:
        'Una exhalación más larga reduce la tensión y deja espacio mental para volver a enfocarte.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Estiramiento suave de pie',
    instrucciones:
        'Eleva los brazos, alarga ambos costados y suelta después cuello y hombros con movimientos lentos.',
    motivo:
        'Libera rigidez acumulada y aporta una activación amable cuando la energía es baja.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Marcha consciente en el sitio',
    instrucciones:
        'Camina sin desplazarte, acompaña el ritmo con los brazos y observa cinco apoyos de cada pie.',
    motivo:
        'El movimiento rítmico aprovecha tu energía disponible y despeja la atención sin acelerarte.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Mirada lejana y respiración',
    instrucciones:
        'Aparta la vista de la pantalla, mira un punto lejano y acompaña la observación con respiración tranquila.',
    motivo:
        'Descansa la vista y reduce el ruido mental sin perder por completo el ritmo de trabajo.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Movilidad rápida de hombros',
    instrucciones:
        'Haz círculos amplios con los hombros, abre el pecho y termina dejando caer los brazos.',
    motivo:
        'Descarga tensión de la parte superior del cuerpo y mantiene una activación equilibrada.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Descarga física breve',
    instrucciones:
        'Haz veinte pasos rápidos en el sitio, diez elevaciones de talones y termina respirando despacio.',
    motivo:
        'Canaliza el exceso de energía y facilita volver a una tarea con una atención más estable.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Respiración cuadrada breve',
    instrucciones:
        'Inhala, mantén, exhala y espera cuatro segundos en cada fase. Repite durante dos minutos.',
    motivo:
        'Da una estructura clara a la respiración y ayuda a ordenar una energía mental elevada.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Soltar manos, mandíbula y hombros',
    instrucciones:
        'Aprieta suavemente manos y mandíbula durante tres segundos y suelta. Repite varias veces.',
    motivo:
        'Convierte tensión acumulada en una sensación clara de descarga sin apagar toda tu energía.',
    duracion: DuracionPausa.dosMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Paseo suave de cinco minutos',
    instrucciones:
        'Camina a un ritmo cómodo, balancea los brazos y evita mirar el móvil durante todo el recorrido.',
    motivo:
        'Eleva gradualmente la activación y permite regresar con más claridad sin consumir mucha energía.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Escaneo corporal sentado',
    instrucciones:
        'Cierra los ojos y recorre mentalmente pies, piernas, abdomen, hombros y rostro, soltando cada zona.',
    motivo:
        'Reduce el esfuerzo mental y ayuda a detectar tensión que estaba pasando inadvertida.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Movilidad restaurativa en silla',
    instrucciones:
        'Mueve tobillos, estira las piernas, gira suavemente el tronco y termina abriendo el pecho.',
    motivo:
        'Combina descanso y movimiento accesible cuando levantarte o caminar no resulta apetecible.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Caminata con conteo',
    instrucciones:
        'Camina durante cinco minutos contando diez pasos y volviendo a empezar cada vez que te distraigas.',
    motivo:
        'Une movimiento y una referencia mental sencilla para recuperar presencia y concentración.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Pausa completa sin pantalla',
    instrucciones:
        'Aléjate de cualquier pantalla, bebe agua despacio y observa el entorno sin buscar nueva información.',
    motivo:
        'Interrumpe la sobrecarga de estímulos y permite que la atención se reorganice de forma natural.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Secuencia de movilidad suave',
    instrucciones:
        'Combina círculos de hombros, giros de tronco, flexiones de rodilla y tres respiraciones profundas.',
    motivo:
        'Mueve las principales zonas rígidas y ofrece una pausa física equilibrada y fácil de seguir.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Mini circuito sin impacto',
    instrucciones:
        'Alterna marcha rápida, sentadillas cortas y elevaciones de brazos durante intervalos de un minuto.',
    motivo:
        'Canaliza una energía alta hacia movimiento controlado y facilita volver a trabajar con calma.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Respiración con punto de enfoque',
    instrucciones:
        'Fija la mirada en un objeto sencillo y cuenta diez respiraciones completas sin cambiar de objetivo.',
    motivo:
        'Reduce la dispersión provocada por el exceso de energía y entrena una atención sostenida.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Descarga de tensión dinámica',
    instrucciones:
        'Sacude el cuerpo, estira brazos y espalda, y termina con un minuto de respiración lenta.',
    motivo:
        'Permite expresar la activación física y cerrar la pausa con una sensación de mayor tranquilidad.',
    duracion: DuracionPausa.cincoMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Paseo de recuperación de diez minutos',
    instrucciones:
        'Camina a ritmo suave, respira por la nariz y aumenta ligeramente el paso durante los últimos minutos.',
    motivo:
        'Ofrece tiempo suficiente para despertar el cuerpo de manera gradual y regresar con más claridad.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Meditación guiada por la respiración',
    instrucciones:
        'Siéntate con apoyo, observa cada inhalación y exhalación y vuelve con suavidad cuando te distraigas.',
    motivo:
        'Descansa sin exigir esfuerzo físico y crea una base tranquila para recuperar concentración.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Secuencia restaurativa en el suelo',
    instrucciones:
        'Túmbate o siéntate con apoyo, abraza las rodillas, gira suavemente y termina estirando todo el cuerpo.',
    motivo:
        'Reduce la carga física y mental mientras mantiene un movimiento mínimo que evita mayor pesadez.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.baja,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Caminata consciente al exterior',
    instrucciones:
        'Camina sin móvil y presta atención por turnos a sonidos, colores, temperatura y contacto de los pies.',
    motivo:
        'El cambio de entorno y la atención sensorial renuevan energía y reducen la fatiga cognitiva.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Escritura breve de descarga',
    instrucciones:
        'Escribe durante siete minutos todo lo que ocupa tu mente y usa los últimos tres para elegir una prioridad.',
    motivo:
        'Saca pensamientos de la memoria de trabajo y convierte la dispersión en un siguiente paso concreto.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Movilidad global con respiración',
    instrucciones:
        'Recorre cuello, hombros, columna, caderas y piernas con movimientos lentos coordinados con la respiración.',
    motivo:
        'Equilibra activación y descanso al movilizar todo el cuerpo sin convertir la pausa en entrenamiento.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.media,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Circuito energizante controlado',
    instrucciones:
        'Alterna dos minutos de marcha rápida, movilidad, sentadillas suaves y respiración de recuperación.',
    motivo:
        'Aprovecha una energía alta de forma estructurada y evita que se convierta en inquietud o dispersión.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.concentrar,
    ],
  ),
  Recomendacion(
    titulo: 'Meditación activa con conteo',
    instrucciones:
        'Camina lentamente contando cuatro pasos al inhalar y seis al exhalar durante todo el recorrido.',
    motivo:
        'Combina movimiento y ritmo respiratorio para ordenar una activación elevada sin detenerte por completo.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.concentrar,
      IntencionPausa.descansar,
    ],
  ),
  Recomendacion(
    titulo: 'Movimiento libre y vuelta a la calma',
    instrucciones:
        'Muévete libremente durante seis minutos y dedica los cuatro últimos a estirar y respirar despacio.',
    motivo:
        'Descarga el exceso de energía y reserva tiempo suficiente para terminar la pausa con serenidad.',
    duracion: DuracionPausa.diezMinutos,
    energia: NivelEnergia.alta,
    intenciones: <IntencionPausa>[
      IntencionPausa.activar,
      IntencionPausa.descansar,
    ],
  ),
];

final Recomendacion porDefecto = Recomendacion(
  titulo: 'Pausa de respiración tranquila',
  instrucciones:
      'Siéntate con apoyo, relaja los hombros y realiza cinco respiraciones lentas sin forzar el ritmo.',
  motivo:
      'Es una opción suave y segura cuando no existe una coincidencia exacta con tus elecciones.',
  duracion: DuracionPausa.dosMinutos,
  energia: NivelEnergia.baja,
  intenciones: <IntencionPausa>[
    IntencionPausa.activar,
    IntencionPausa.concentrar,
    IntencionPausa.descansar,
  ],
);
