
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/models/app_user.dart';
import 'package:womens_safety_app/pages/login_page.dart';
import 'package:womens_safety_app/pages/permission_page.dart';
import 'package:womens_safety_app/widgets/applink_widget.dart';
import 'package:womens_safety_app/widgets/app_background_widget.dart';

void _showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _blood = TextEditingController();
  final _pin = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _blood.dispose();
    _pin.dispose();
    super.dispose();
  }

  void _create() {
    final name = _name.text.trim();
    final email = _email.text.trim();
    final phone = _phone.text.trim();
    final blood = _blood.text.trim();
    final pin = _pin.text.trim();

    if (name.isEmpty) {
      _showSnack(context, 'Please enter your full name');
      return;
    }

    if (email.isEmpty ||
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
            .hasMatch(email)) {
      _showSnack(context, 'Enter a valid email address');
      return;
    }

    if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) {
      _showSnack(context, 'Enter a valid 10-digit phone number');
      return;
    }

    if (!RegExp(r'^[0-9]{4}$').hasMatch(pin)) {
      _showSnack(context, 'PIN must be 4 digits');
      return;
    }

    AppUserStore.saveUser(
      AppUser(
        name: name,
        email: email,
        phone: '+977 $phone',
        bloodGroup: blood.isEmpty ? 'Not provided' : blood,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PermissionPage(),
      ),
    );
  }

  // REUSABLE INPUT DECORATION

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    bool obscure = false,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: AppColors.muted.withOpacity(0.65),
        fontSize: 14,
      ),
      prefixIcon: Icon(
        icon,
        color: AppColors.purple,
        size: 20,
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 16,
      ),
      counterText: '',
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(
          color: AppColors.purple,
          width: 1.6,
        ),
      ),
    );
  }

  Widget _buildField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    required TextInputType keyboardType,
    int? maxLength,
    bool obscure = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.text,
          ),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLength: maxLength,
          obscureText: obscure,
          decoration: _inputDecoration(
            hint: hint,
            icon: icon,
            obscure: obscure,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackgroundWidget(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 26,
              vertical: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                // APP BRANDING

                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 65,
                        height: 65,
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
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 3,
                          color: AppColors.purpleDark,
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        'Your safety, our priority.',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // HEADING

                const Text(
                  'Create account',
                  style: TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),
                ),

                const SizedBox(height: 7),

                const Text(
                  'Let’s get to know you. Add your details '
                  'so we can help keep you safe.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: AppColors.muted,
                  ),
                ),

                const SizedBox(height: 23),

                // SIGNUP FORM CARD

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(21),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(23),
                    border: Border.all(
                      color: AppColors.border.withOpacity(0.6),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.purple.withOpacity(0.07),
                        blurRadius: 22,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Personal information',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.purpleDark,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // FULL NAME

                      _buildField(
                        label: 'Full name',
                        hint: 'Enter your full name',
                        icon: Icons.person_outline,
                        controller: _name,
                        keyboardType: TextInputType.name,
                      ),

                      const SizedBox(height: 15),

                      // EMAIL ADDRESS

                      _buildField(
                        label: 'Email address',
                        hint: 'example@gmail.com',
                        icon: Icons.email_outlined,
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 15),

                      // PHONE NUMBER

                      _buildField(
                        label: 'Phone number',
                        hint: '98XXXXXXXX',
                        icon: Icons.phone_outlined,
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                      ),

                      const SizedBox(height: 15),

                      // BLOOD GROUP

                      _buildField(
                        label: 'Blood group (optional)',
                        hint: 'e.g. O+',
                        icon: Icons.bloodtype_outlined,
                        controller: _blood,
                        keyboardType: TextInputType.text,
                        maxLength: 3,
                      ),

                      const SizedBox(height: 15),

                      // APP PIN

                      _buildField(
                        label: 'Create 4-digit app PIN',
                        hint: 'Enter your 4-digit PIN',
                        icon: Icons.lock_outline,
                        controller: _pin,
                        keyboardType: TextInputType.number,
                        maxLength: 4,
                        obscure: true,
                      ),

                      const SizedBox(height: 9),

                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: AppColors.purple,
                            size: 16,
                          ),

                          SizedBox(width: 7),

                          Expanded(
                            child: Text(
                              'Your PIN is intended for additional '
                              'app security.',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.muted,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // CREATE ACCOUNT BUTTON

                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _create,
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
                                'Create account',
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
                    ],
                  ),
                ),

                const SizedBox(height: 23),

                // LOGIN LINK

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Already have an account?',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.muted,
                      ),
                    ),

                    ApplinkWidget(
                      label: ' Log in',
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                const Center(
                  child: Text(
                    'Help is just a click away.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.purpleDark,
                    ),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
