
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';

class AppBackgroundWidget extends StatelessWidget {
  final Widget child;

  const AppBackgroundWidget({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF1EAFE),
            Color(0xFFF9F7FC),
            Colors.white,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Top-right decorative circle
          Positioned(
            top: -85,
            right: -65,
            child: _buildCircle(
              220,
              AppColors.purpleLight.withOpacity(0.65),
            ),
          ),

          // Bottom-left decorative circle
          Positioned(
            bottom: -100,
            left: -75,
            child: _buildCircle(
              230,
              const Color(0xFFE5D9FA).withOpacity(0.55),
            ),
          ),

          // Small decorative circle
          Positioned(
            top: 250,
            right: -25,
            child: _buildCircle(
              75,
              const Color(0xFFDCD0F5).withOpacity(0.35),
            ),
          ),

          // Main page content
          child,
        ],
      ),
    );
  }

  Widget _buildCircle(double size, Color color) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}
