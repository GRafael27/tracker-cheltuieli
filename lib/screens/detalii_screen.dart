import 'package:flutter/material.dart';
import '../models/cheltuiala.dart';

class DetaliiScreen extends StatelessWidget {
  final Cheltuiala cheltuiala;

  const DetaliiScreen({super.key, required this.cheltuiala});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalii'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(cheltuiala.descriere),
            Text('${cheltuiala.suma} RON'),
            Text(cheltuiala.categorie),
          ],
        ),
      ),
    );
  }
}