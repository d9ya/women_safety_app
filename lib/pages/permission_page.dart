
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/contact_page.dart';
import 'package:womens_safety_app/widgets/app_background_widget.dart';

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
      'Location access',
      'Share your location with trusted contacts during an emergency.',
    ),
    _Permission(
      Icons.mic_none_rounded,
      'Microphone access',
      'Record audio when an emergency alert is activated.',
    ),
    _Permission(
      Icons.sms_outlined,
      'SMS access',
      'Send emergency messages even when internet is unavailable.',
    ),
    _Permission(
      Icons.notifications_none_rounded,
      'Notifications',
      'Receive important alerts and safety reminders.',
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
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackgroundWidget(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(
                    24,
                    25,
                    24,
                    20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // APP BRANDING

                      Center(
                        child: Column(
                          children: [
                            Container(
                              height: 65,
                              width: 65,
                              decoration: BoxDecoration(
                                color: AppColors.purpleLight,
                                borderRadius: BorderRadius.circular(21),
                              ),
                              child: const Icon(
                                Icons.shield_rounded,
                                color: AppColors.purple,
                                size: 36,
                              ),
                            ),

                            const SizedBox(height: 9),

                            const Text(
                              'SURAKSHA',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 3,
                                color: AppColors.purpleDark,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      // STEP INDICATOR

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'ACCOUNT SETUP',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                              color: AppColors.purple,
                            ),
                          ),

                          Text(
                            'STEP 1 OF 2',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.muted,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: const LinearProgressIndicator(
                          value: 0.5,
                          minHeight: 5,
                          backgroundColor: AppColors.purpleLight,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.purple,
                          ),
                        ),
                      ),

                      const SizedBox(height: 27),

                      // HEADING

                      const Text(
                        'Your safety comes first.',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text,
                        ),
                      ),

                      const SizedBox(height: 9),

                      const Text(
                        'Allow the permissions below to help '
                        'Suraksha work when you need it most.',
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.6,
                          color: AppColors.muted,
                        ),
                      ),

                      const SizedBox(height: 23),

                      // INFORMATION BANNER

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.purpleLight.withOpacity(0.75),
                          borderRadius: BorderRadius.circular(17),
                          border: Border.all(
                            color: AppColors.purpleLight,
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.verified_user_outlined,
                              color: AppColors.purple,
                              size: 29,
                            ),

                            SizedBox(width: 12),

                            Expanded(
                              child: Text(
                                'These permissions help your trusted '
                                'contacts reach you and respond to '
                                'emergencies.',
                                style: TextStyle(
                                  fontSize: 12,
                                  height: 1.5,
                                  color: AppColors.purpleDark,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        'Required permissions',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // PERMISSION CARDS

                      for (final permission in _permissions) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(15),
                          margin: const EdgeInsets.only(bottom: 13),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.95),
                            borderRadius: BorderRadius.circular(19),
                            border: Border.all(
                              color: AppColors.border.withOpacity(0.6),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.purple.withOpacity(0.04),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 49,
                                width: 49,
                                decoration: BoxDecoration(
                                  color: AppColors.purpleLight,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  permission.icon,
                                  color: AppColors.purple,
                                  size: 25,
                                ),
                              ),

                              const SizedBox(width: 13),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      permission.title,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.text,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      permission.description,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        height: 1.4,
                                        color: AppColors.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              if (_allowed.contains(permission.title))
                                const Icon(
                                  Icons.check_circle_rounded,
                                  color: AppColors.green,
                                  size: 25,
                                )
                              else
                                SizedBox(
                                  height: 36,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      _allow(permission.title);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.purple,
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(11),
                                      ),
                                    ),
                                    child: const Text(
                                      'Allow',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 8),

                      // PRIVACY NOTE

                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: 15,
                            color: AppColors.muted,
                          ),

                          SizedBox(width: 6),

                          Text(
                            'Your safety and privacy matter.',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // CONTINUE BUTTON

              Container(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ContactPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.purple,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Continue',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(width: 10),

                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
