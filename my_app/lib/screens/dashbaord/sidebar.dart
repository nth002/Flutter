import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final bool isCollapsed;
  final VoidCallback onToggle;
  final Function(int) onItemSelected;
  final int selectedIndex;
  final List<String> labels;

  const Sidebar({
    super.key,
    required this.isCollapsed,
    required this.onToggle,
    required this.onItemSelected,
    required this.selectedIndex,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: isCollapsed ? 60 : 200,
      duration: const Duration(milliseconds: 300),
      color: Colors.deepPurple,
      child: Column(
        children: [
          IconButton(
            icon: Icon(isCollapsed ? Icons.arrow_right : Icons.arrow_left, color: Colors.white),
            onPressed: onToggle,
          ),
          const Divider(color: Colors.white),
          ...labels.asMap().entries.map((entry) {
            final index = entry.key;
            final label = entry.value;
            return ListTile(
              leading: const Icon(Icons.circle, color: Colors.white),
              title: isCollapsed ? null : Text(label, style: const TextStyle(color: Colors.white)),
              selected: selectedIndex == index,
              selectedTileColor: Colors.deepPurple.shade800,
              onTap: () => onItemSelected(index),
            );
          })
        ],
      ),
    );
  }
}
