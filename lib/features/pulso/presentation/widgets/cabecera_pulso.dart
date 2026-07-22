import 'package:flutter/material.dart';
import 'package:pulso/presentation/theme/pulso_colors.dart';

class CabeceraPulso extends StatelessWidget {
  const CabeceraPulso({super.key, required this.usarTituloCompacto});

  final bool usarTituloCompacto;

  @override
  Widget build(BuildContext context) {
    final TextTheme textos = Theme.of(context).textTheme;
    final TextStyle? estiloTitulo = usarTituloCompacto
        ? textos.displaySmall?.copyWith(fontSize: 28, height: 36 / 28)
        : textos.displaySmall;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const ExcludeSemantics(
              child: Icon(
                Icons.monitor_heart_outlined,
                size: 16,
                color: primary,
              ),
            ),
            const SizedBox(width: 8),
            Text('PULSO', style: textos.labelLarge?.copyWith(color: primary)),
          ],
        ),
        const SizedBox(height: 8),
        Semantics(
          header: true,
          child: Text('Una pausa breve para este momento', style: estiloTitulo),
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Text(
            'Elige el tiempo, tu energía y tu intención. '
            'Pulso te propondrá una idea concreta.',
            style: textos.bodyLarge,
          ),
        ),
      ],
    );
  }
}
