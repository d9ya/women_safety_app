
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/contact_page.dart';
import 'package:womens_safety_app/widgets/appcard_widget.dart';
import 'package:womens_safety_app/widgets/pagescaffold_widget.dart';
import 'package:womens_safety_app/widgets/primary_button_widget.dart';

class _Permission {
  final IconData icon;
  final String title;
  final String description;

  const _Permission(
    this.icon,
    this.title,
    this.description,
  );
}

class PermissionPage extends StatefulWidget {
  const PermissionPage({super.key});

  @override
  State<PermissionPage> createState() => _PermissionPageState();
}

class _PermissionPageState extends State<PermissionPage> {
  static const _permissions = [
    _Permission(
      Icons.location_on_outlined,
      'Location',
      'Share where you are during an alert',
    ),
    _Permission(
      Icons.mic_none,
      'Microphone',
      'Record audio as evidence',
    ),
    _Permission(
      Icons.chat_bubble_outline,
      'SMS',
      'Text contacts when offline',
    ),
    _Permission(
      Icons.notifications_none,
      'Notification',
      'Alerts and check-in reminders',
    ),
  ];

  final Set<String> _allowed = {};

  void _allow(String title) {
    setState(() {
      _allowed.add(title);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Pagescaffold(
      title: 'Allow what is needed',
      subtitle:
          'These let the app send help even when your screen is locked.',

      showBack: false,

      bottom: PrimaryButtonWidget(
          label: 'Continue',
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const ContactPage(),
              ),
            );
          },
        ),

      child: Column(
        children: [
          for (final p in _permissions) ...[
            AppcardWidget(
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.purpleLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      p.icon,
                      color: AppColors.purple,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.title,
                          style: AppText.bold,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          p.description,
                          style: AppText.small,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 8),

                  if (_allowed.contains(p.title))
                    const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.check_circle,
                          color: AppColors.green,
                          size: 20,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Allowed',
                          style: TextStyle(
                            color: AppColors.green,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    )
                  else
                    ElevatedButton(
                      onPressed: () => _allow(p.title),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.purple,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text(
                        'Allow',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
