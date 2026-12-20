import 'package:flutter/material.dart';
import 'views/formulaire_page.dart';

void main() {
  runApp(const DesignSystemApp());
}

class DesignSystemApp extends StatelessWidget {
  const DesignSystemApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Design System Mobile',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const FormulairePage(),
    );
  }
}
