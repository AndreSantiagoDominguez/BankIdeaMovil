import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_colors.dart';

/// Chip que muestra el status del proyecto con colores semánticos
class StatusChip extends StatelessWidget {
  final String status;
  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (fg, bg) = _getColors(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  (Color, Color) _getColors(String status) {
    switch (status) {
      case 'Idea':         return (AppColors.ideaFg, AppColors.ideaBg);
      case 'Planeado':     return (AppColors.plannedFg, AppColors.plannedBg);
      case 'En progreso':  return (AppColors.progressFg, AppColors.progressBg);
      case 'Completado':   return (AppColors.doneFg, AppColors.doneBg);
      case 'Abandonado':   return (AppColors.abandonedFg, AppColors.abandonedBg);
      default:             return (AppColors.ideaFg, AppColors.ideaBg);
    }
  }
}
