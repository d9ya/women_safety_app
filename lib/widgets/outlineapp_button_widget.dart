import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';

class OutlineappButtonWidget extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color color;

  const new({
    super.key,
    required this.label,
    required this.onPressed,
    this.color =AppColors.purple,
    });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed, 
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          backgroundColor: Colors.white,
          shape: BeveledRectangleBorder( borderRadius: BorderRadiusGeometry.circular(14),),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        child: Text(label),
        ),
    );
  }
}