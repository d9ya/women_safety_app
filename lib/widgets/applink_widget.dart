
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';

class ApplinkWidget extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;

  const new({
    super.key,
    required this.label,
    required this.onTap, 
    this.color = AppColors.purple,
    });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap, 
      style: TextButton.styleFrom(
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ), 
      child: Text(
        label,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          decoration: TextDecoration.underline,
          color: color,
        ),
      ) 
      );
  }
}