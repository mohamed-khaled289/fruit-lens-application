import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/fruitmodels.dart';

// وصف الصف الثابت: أيقونة + عنوان + إزاي أجيب القيمة من الـ Model
class _RowSpec {
  const _RowSpec(this.icon, this.label, this.read);

  final IconData icon;
  final String label;
  final String Function(FruitResult) read;
}

class FruitInfoCard extends StatelessWidget {
  const FruitInfoCard({super.key, required this.result, required this.s});

  final FruitResult result;
  final double s; // معامل الـ responsive

  static const _dark = Color(0xFF005411);
  static const _bg = Color(0xFFF4F6EC);

  static final List<_RowSpec> _rows = [
    _RowSpec(Icons.restaurant, 'Calories', (r) => r.calories),
    _RowSpec(Icons.public, 'Origin', (r) => r.origin),
    _RowSpec(Icons.calendar_month, 'Season', (r) => r.season),
    _RowSpec(Icons.palette, 'Color', (r) => r.color),
    _RowSpec(Icons.sentiment_satisfied_alt, 'Taste', (r) => r.taste),
    _RowSpec(Icons.inventory_2, 'Storage', (r) => r.storage),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 18 * s, vertical: 8 * s),
      decoration: BoxDecoration(
        color: _bg,
        borderRadius: BorderRadius.circular(22 * s),
      ),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: _rows.length,
        itemBuilder: (context, index) {
          final row = _rows[index];
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 9 * s),
            child: Row(
              children: [
                Icon(row.icon, size: 24 * s, color: _dark),
                SizedBox(width: 14 * s),
                Expanded(
                  flex: 5,
                  child: Text(
                    row.label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14 * s,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF1B1B1B),
                    ),
                  ),
                ),
                Expanded(
                  flex: 6,
                  child: Text(
                    row.read(result),
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14 * s,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF3A3A3A),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
