import 'package:flutter/material.dart';

class DashboardGrid extends StatelessWidget {
  const DashboardGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'label': 'Organization', 'icon': Icons.business, 'color': Colors.indigo},
      {'label': 'Branch', 'icon': Icons.apartment, 'color': Colors.teal},
      {'label': 'Department', 'icon': Icons.account_tree, 'color': Colors.blue},
      {'label': 'User', 'icon': Icons.people, 'color': Colors.deepPurple},
      {'label': 'Asset', 'icon': Icons.devices, 'color': Colors.orange},
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 3 / 2,
      children: List.generate(items.length, (index) {
        final item = items[index];

        final String label = item['label'] as String;
        final IconData icon = item['icon'] as IconData;
        final Color color = item['color'] as Color;

        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: color.withOpacity(0.1),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
