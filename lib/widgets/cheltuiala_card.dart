import 'package:flutter/material.dart';
import '../models/cheltuiala.dart';

class CheltuialaCard extends StatelessWidget {
  final Cheltuiala cheltuiala;
  final VoidCallback onDelete;
  final VoidCallback onTap;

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

  CheltuialaCard({
    required this.cheltuiala,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color culoare = culoriCategorii[cheltuiala.categorie] ?? Colors.grey;
    IconData iconita = icoaneCategorii[cheltuiala.categorie] ?? Icons.category;

    String ora =
        '${cheltuiala.data.hour.toString().padLeft(2, '0')}:${cheltuiala.data.minute.toString().padLeft(2, '0')}';
    String ziua =
        '${cheltuiala.data.day.toString().padLeft(2, '0')}.${cheltuiala.data.month.toString().padLeft(2, '0')}';

    return Card(
      margin: EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: culoare, width: 5)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: culoare.withOpacity(0.15),
              child: Icon(iconita, color: culoare, size: 22),
            ),
            title: Text(
              cheltuiala.descriere,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            subtitle: Text(
              '${cheltuiala.categorie}  •  $ziua $ora',
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${cheltuiala.suma.toStringAsFixed(2)} RON',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline, color: Colors.red, size: 20),
                  onPressed: onDelete,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}