import 'package:flutter/material.dart';
import '../models/cheltuiala.dart';

class AddScreen extends StatefulWidget {
  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final TextEditingController _descriereCtrl = TextEditingController();
  final TextEditingController _sumaCtrl = TextEditingController();

  String _categorie = 'Mâncare';

  final List<String> _categorii = [
    'Mâncare',
    'Transport',
    'Utilități',
    'Altele',
  ];

  static const Map<String, Color> culoriCategorii = {
    'Mâncare': Colors.orange,
    'Transport': Colors.blue,
    'Utilități': Colors.purple,
    'Altele': Colors.teal,
  };

  static const Map<String, IconData> icoaneCategorii = {
    'Mâncare': Icons.restaurant,
    'Transport': Icons.directions_car,
    'Utilități': Icons.home,
    'Altele': Icons.category,
  };

  void salveaza() {
    String descriere = _descriereCtrl.text.trim();

    double? suma = double.tryParse(
      _sumaCtrl.text.trim().replaceAll(',', '.'),
    );

    if (descriere.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Descrierea nu poate fi goală!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    if (suma == null || suma <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Introdu o sumă validă!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    Navigator.pop(
      context,
      Cheltuiala(
        descriere: descriere,
        suma: suma,
        categorie: _categorie,
      ),
    );
  }

  @override
  void dispose() {
    _descriereCtrl.dispose();
    _sumaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color culoare =
        culoriCategorii[_categorie] ?? Colors.deepPurple;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cheltuială Nouă'),
        backgroundColor: culoare,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            TextField(
              controller: _descriereCtrl,
              autofocus: true,
              decoration: InputDecoration(
                labelText: 'Descriere',
                hintText: 'Ex: Cumpărături Lidl',
                prefixIcon: const Icon(Icons.edit),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 18),

            TextField(
              controller: _sumaCtrl,
              keyboardType:
              const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Sumă (RON)',
                hintText: 'Ex: 45.50',
                prefixIcon: const Icon(Icons.attach_money),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Categorie',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: _categorii.map((cat) {
                final Color c =
                    culoriCategorii[cat] ?? Colors.grey;

                final bool sel = _categorie == cat;

                return Expanded(
                  child: Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _categorie = cat;
                        });
                      },
                      child: AnimatedContainer(
                        duration:
                        const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: sel
                              ? c.withOpacity(0.15)
                              : Colors.grey.shade100,
                          borderRadius:
                          BorderRadius.circular(16),
                          border: Border.all(
                            color: sel
                                ? c
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              icoaneCategorii[cat],
                              color: c,
                              size: 28,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              cat,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: sel
                                    ? c
                                    : Colors.black87,
                                fontWeight: sel
                                    ? FontWeight.bold
                                    : FontWeight.w500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: salveaza,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Salvează',
                  style: TextStyle(fontSize: 17),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: culoare,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}