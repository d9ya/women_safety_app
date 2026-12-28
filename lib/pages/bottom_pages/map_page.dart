
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/widgets/app_background_widget.dart';

class MapPage extends StatelessWidget {
  const MapPage({super.key});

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
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Safety Map',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF202027),
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Find safe places around you.',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.muted,
                  ),
                ),

                const SizedBox(height: 22),

                // CURRENT LOCATION CARD

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.purpleLight,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.my_location,
                          color: AppColors.purple,
                          size: 25,
                        ),
                      ),

                      const SizedBox(width: 14),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your current location',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.muted,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Kathmandu, Nepal',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          _showMessage(
                            context,
                            'Live location will be available soon.',
                          );
                        },
                        icon: const Icon(
                          Icons.refresh,
                          color: AppColors.purple,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // NEARBY PLACES HEADING

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Nearby safety places',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        _showMessage(
                          context,
                          'Nearby places feature will be available soon.',
                        );
                      },
                      child: const Text(
                        'See all',
                        style: TextStyle(
                          color: AppColors.purple,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                _placeCard(
                  icon: Icons.local_hospital_outlined,
                  title: 'Nearby Hospital',
                  subtitle: 'Emergency medical assistance',
                  onTap: () => _showMessage(
                    context,
                    'Hospital locations will be available soon.',
                  ),
                ),

                _placeCard(
                  icon: Icons.local_police_outlined,
                  title: 'Police Station',
                  subtitle: 'Police and emergency assistance',
                  onTap: () => _showMessage(
                    context,
                    'Police station locations will be available soon.',
                  ),
                ),

                _placeCard(
                  icon: Icons.local_pharmacy_outlined,
                  title: 'Nearby Pharmacy',
                  subtitle: 'Medical supplies and medicines',
                  onTap: () => _showMessage(
                    context,
                    'Pharmacy locations will be available soon.',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // NEARBY PLACE CARD

  Widget _placeCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 1,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.purpleLight,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(
            icon,
            color: AppColors.purple,
            size: 25,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.muted,
            ),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: AppColors.muted,
        ),
      ),
    );
  }
}
