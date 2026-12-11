import 'package:flutter/widgets.dart';

class InfobannerWidget extends StatelessWidget {
  final String text;
  final Color background;
  final Color foreground;

  const new({
    super.key,
    required this.text,
    required this.background,
    required this.foreground,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16 , vertical: 14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: foreground,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
    );
  }
}