
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';

class Pagescaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? bottom;
  final bool showBack;

  const Pagescaffold({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.bottom,
    this.showBack = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: showBack
          ? AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            )
          : null,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: showBack ? 4 : 16),

              Text(
                title,
                style: AppText.title,
              ),

              if (subtitle != null) ...[
                const SizedBox(height: 8),
                Text(
                  subtitle!,
                  style: AppText.subtitle,
                ),
              ],

              const SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  child: SizedBox(
                    width: double.infinity,
                    child: child,
                  ),
                ),
              ),

              if (bottom != null) ...[
                const SizedBox(height: 12),
                bottom!,
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
