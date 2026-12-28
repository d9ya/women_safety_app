
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/widgets/app_background_widget.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackgroundWidget(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Namaste',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF202027),
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  'You are safe. Help is one press away.',
                  style: TextStyle(
                    fontSize: 17,
                    color: AppColors.muted,
                  ),
                ),

                const SizedBox(height: 42),

                // SOS BUTTON

                Center(
                  child: GestureDetector(
                    onTap: () {
                      _showMessage(
                        context,
                        'Demo SOS alert activated!',
                      );
                    },
                    child: Container(
                      width: 235,
                      height: 235,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5C7C7),
                        borderRadius: BorderRadius.circular(65),
                      ),
                      padding: const EdgeInsets.all(13),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFD92D30),
                          borderRadius: BorderRadius.circular(55),
                        ),
                        child: const Center(
                          child: Text(
                            'SOS',
                            style: TextStyle(
                              fontSize: 44,
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                const Center(
                  child: Text(
                    'Press and hold 3 seconds, or shake your phone',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.muted,
                    ),
                  ),
                ),

                const SizedBox(height: 36),

                // SAFETY FEATURE CARDS

                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.25,
                  children: [
                    _featureCard(
                      context,
                      Icons.call_outlined,
                      'Fake call',
                      'Simulate an incoming call',
                    ),

                    _featureCard(
                      context,
                      Icons.near_me_outlined,
                      'Safe journey',
                      'Share your journey',
                    ),

                    _featureCard(
                      context,
                      Icons.volume_up_outlined,
                      'Siren',
                      'Activate safety siren',
                    ),

                    _featureCard(
                      context,
                      Icons.location_on_outlined,
                      'Nearby help',
                      'Find help nearby',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _featureCard(
    BuildContext context,
    IconData icon,
    String title,
    String description,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title selected')),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 30,
              color: AppColors.purple,
            ),

            const SizedBox(height: 12),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF202027),
              ),
            ),

            const SizedBox(height: 4),

            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
