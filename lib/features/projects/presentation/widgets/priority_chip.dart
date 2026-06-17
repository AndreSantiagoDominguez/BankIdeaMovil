import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_colors.dart';

/// Chip que muestra la prioridad del proyecto con colores semánticos
class PriorityChip extends StatelessWidget {
  final String priority;
  const PriorityChip({super.key, required this.priority});

  @override
  Widget build(BuildContext context) {
    final (fg, bg, icon) = _getStyle(priority);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: fg, size: 14),
          const SizedBox(width: 4),
          Text(
            priority,
            style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  (Color, Color, IconData) _getStyle(String priority) {
    switch (priority) {
      case 'Alta':  return (AppColors.highFg, AppColors.highBg, Icons.keyboard_arrow_up);
      case 'Media': return (AppColors.medFg, AppColors.medBg, Icons.remove);
      case 'Baja':  return (AppColors.lowFg, AppColors.lowBg, Icons.keyboard_arrow_down);
      default:      return (AppColors.medFg, AppColors.medBg, Icons.remove);
    }
  }
}
