import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final Color background;
  final Color iconColor;

  const new({
    super.key,
    this.size = 88,
    this.background = AppColors.purple,
    this.iconColor = Colors.white,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration:BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.25),
      ),
      child:Icon(Icons.shield_outlined, size: size*0.5,color: iconColor,),
    );
  }
}

//ful-width filled button
class Prima extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}