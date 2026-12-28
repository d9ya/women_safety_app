
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/login_page.dart';
import 'package:womens_safety_app/pages/signup_page.dart';

import 'package:womens_safety_app/widgets/app_logo_widget.dart';
import 'package:womens_safety_app/widgets/choicetile_widget.dart';
import 'package:womens_safety_app/widgets/outlineapp_button_widget.dart';
import 'package:womens_safety_app/widgets/primary_button_widget.dart';
import 'package:womens_safety_app/widgets/app_background_widget.dart';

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
      backgroundColor: Colors.transparent,
      body: AppBackgroundWidget(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 20,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 40,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),

                        // TOP BRANDING

                        const AppLogo(size: 86),

                        const SizedBox(height: 15),

                        const Text(
                          'SURAKSHA',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 4,
                            color: AppColors.purpleDark,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          'Your safety, our priority.',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.muted,
                          ),
                        ),

                        const SizedBox(height: 35),

                        // HERO ILLUSTRATION

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 30,
                            horizontal: 20,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.72),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: AppColors.purpleLight,
                            ),
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: 145,
                                width: 145,
                                decoration: BoxDecoration(
                                  color: AppColors.purpleLight,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.purple.withOpacity(0.10),
                                      blurRadius: 25,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.shield_rounded,
                                  size: 88,
                                  color: AppColors.purple,
                                ),
                              ),

                              const SizedBox(height: 22),

                              const Text(
                                'Your safety matters.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.text,
                                ),
                              ),

                              const SizedBox(height: 10),

                              const Text(
                                'Help is just one press away. '
                                'Stay connected with the people '
                                'who care about you.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  height: 1.6,
                                  color: AppColors.muted,
                                ),
                              ),

                              const SizedBox(height: 20),

                              // SAFETY HIGHLIGHT

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.favorite_rounded,
                                    size: 17,
                                    color: AppColors.purple,
                                  ),

                                  const SizedBox(width: 7),

                                  const Text(
                                    'Stay safe. Stay connected.',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.purpleDark,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 28),

                        // LANGUAGE SELECTION

                        Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Choose your language',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.text,
                                ),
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
                            ],
                          ),
                        ),

                        const Spacer(),

                        const SizedBox(height: 32),

                        // CREATE ACCOUNT

                        PrimaryButtonWidget(
                          label: 'Create Account',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignupPage(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 13),

                        // LOGIN

                        OutlineappButtonWidget(
                          label: 'Log in',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginPage(),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 22),

                        const Text(
                          'Help is just a click away.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
