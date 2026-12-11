
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/login_page.dart';
import 'package:womens_safety_app/pages/signup_page.dart';
import 'package:womens_safety_app/widgets/app_logo_widget.dart';
import 'package:womens_safety_app/widgets/choicetile_widget.dart';
import 'package:womens_safety_app/widgets/outlineapp_button_widget.dart';
import 'package:womens_safety_app/widgets/primary_button_widget.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 24),

                        const AppLogo(size: 84),

                        const SizedBox(height: 24),

                        const Text(
                          'Suraksha',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            color: AppColors.text,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'Help in one press. Your trusted people always know where you are.',
                          style: AppText.subtitle,
                        ),

                        const SizedBox(height: 28),

                        const Text(
                          'Choose Language',
                          style: AppText.label,
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: Choicetile(
                                label: 'English',
                                selected: _language == 'English',
                                onTap: () {
                                  setState(() {
                                    _language = 'English';
                                  });
                                },
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Choicetile(
                                label: 'नेपाली',
                                selected: _language == 'नेपाली',
                                onTap: () {
                                  setState(() {
                                    _language = 'नेपाली';
                                  });
                                },
                              ),
                            ),
                          ],
                        ),

                        const Spacer(),

                        const SizedBox(height: 32),

                        PrimaryButtonWidget(
                          label: 'Create Account',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context)=> const SignupPage(),
                                ) ,
                                );
                          },
                        ),

                        const SizedBox(height: 12),

                        OutlineappButtonWidget(
                          label: 'Log in',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context)=> const LoginPage(),
                                ) ,
                                );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
