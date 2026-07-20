import 'package:flutter/material.dart';
import 'package:pulso/features/pulso/presentation/screens/pantalla_pulso.dart';
import 'package:pulso/presentation/theme/pulso_theme.dart';

class AppPulso extends StatelessWidget {
  const AppPulso({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: crearTemaPulso(),
      title: "Aplicación Pulso",
      home: PantallaPulso(),
    );
  }
}
