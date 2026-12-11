import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';

class ApptextfieldWidget extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController? controller;
  final bool obscure;
  final TextInputType? keyboardType;
  final int? maxLength;
  final bool readOnly;
  final VoidCallback? onTap;

  const new({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.keyboardType,
    this.maxLength,
    this.onTap,
    this.obscure = false,
    this.readOnly = false, required TextInputType keyborderType,
    });

    OutlineInputBorder _border( Color color, double width) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: width),
    );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label,style: AppText.label,),
        const SizedBox(height: 6,),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          readOnly: readOnly,
          onTap: onTap,
          inputFormatters: maxLength == null ? null : [LengthLimitingTextInputFormatter(maxLength!)],
          style: const TextStyle(fontSize: 16, color:  AppColors.text),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.hint),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: _border(AppColors.border, 1.2),
            focusedBorder: _border(AppColors.purple, 2),
          ),
        ),
      ],
    );
  }
}