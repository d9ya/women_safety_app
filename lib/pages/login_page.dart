
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/models/app_user.dart';
import 'package:womens_safety_app/pages/otp_page.dart';
import 'package:womens_safety_app/pages/signup_page.dart';

import 'package:womens_safety_app/widgets/applink_widget.dart';
import 'package:womens_safety_app/widgets/app_background_widget.dart';

void _showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  // LOGIN AND VALIDATE USER DETAILS

  void _sendOtp() {
    final name = _name.text.trim();
    final email = _email.text.trim();
    final phone = _phone.text.trim();

    // FULL NAME VALIDATION

    if (name.isEmpty) {
      _showSnack(context, 'Please enter your full name');
      return;
    }

    // EMAIL VALIDATION

    if (email.isEmpty ||
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
            .hasMatch(email)) {
      _showSnack(context, 'Enter a valid email address');
      return;
    }

    // PHONE VALIDATION

    if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) {
      _showSnack(context, 'Enter a valid 10-digit phone number');
      return;
    }

    final formattedPhone = '+977 $phone';

    // GET REGISTERED USER

    final user = AppUserStore.getUser();

    if (user == null) {
      _showSnack(
        context,
        'Please create an account first.',
      );
      return;
    }

    // CHECK FULL NAME

    if (user.name.toLowerCase() != name.toLowerCase()) {
      _showSnack(
        context,
        'Full name does not match.',
      );
      return;
    }

    // CHECK EMAIL

    if (user.email.toLowerCase() != email.toLowerCase()) {
      _showSnack(
        context,
        'Email address does not match.',
      );
      return;
    }

    // CHECK PHONE NUMBER

    if (user.phone != formattedPhone) {
      _showSnack(
        context,
        'Phone number does not match.',
      );
      return;
    }

    // NAVIGATE TO OTP PAGE

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OtpPage(
          phoneNumber: formattedPhone,
        ),
      ),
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
              vertical: 25,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 25),

                // APP LOGO

                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 78,
                        height: 78,
                        decoration: BoxDecoration(
                          color: AppColors.purpleLight,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: const Icon(
                          Icons.shield_rounded,
                          color: AppColors.purple,
                          size: 43,
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'SURAKSHA',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 3,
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
                    ],
                  ),
                ),

                const SizedBox(height: 55),

                // WELCOME TEXT

                const Text(
                  'Welcome back!',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: AppColors.text,
                  ),
                ),

                const SizedBox(height: 9),

                const Text(
                  'We are glad to have you back. '
                  'Log in to continue your safety journey.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: AppColors.muted,
                  ),
                ),

                const SizedBox(height: 32),

                // LOGIN CARD

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.94),
                    borderRadius: BorderRadius.circular(24),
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

                      // FULL NAME

                      const Text(
                        'Full name',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextField(
                        controller: _name,
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                          hintText: 'Enter your full name',
                          hintStyle: TextStyle(
                            color: AppColors.muted.withOpacity(0.65),
                            fontSize: 14,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(
                            Icons.person_outline,
                            color: AppColors.purple,
                            size: 20,
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 12,
                          ),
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
                        ),
                      ),

                      const SizedBox(height: 22),

                      // EMAIL ADDRESS

                      const Text(
                        'Email address',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Enter your registered email address.',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),

                      const SizedBox(height: 18),

                      TextField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: 'example@gmail.com',
                          hintStyle: TextStyle(
                            color: AppColors.muted.withOpacity(0.65),
                            fontSize: 14,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(
                            Icons.email_outlined,
                            color: AppColors.purple,
                            size: 20,
                          ),
                          contentPadding:
                              const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 12,
                          ),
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
                        ),
                      ),

                      const SizedBox(height: 22),

                      // PHONE NUMBER

                      const Text(
                        'Phone number',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Enter your registered mobile number.',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 55,
                            width: 76,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.purpleLight.withOpacity(0.55),
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: AppColors.border,
                              ),
                            ),
                            child: const Text(
                              '+977',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.purpleDark,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: TextField(
                              controller: _phone,
                              keyboardType: TextInputType.phone,
                              maxLength: 10,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                              decoration: InputDecoration(
                                counterText: '',
                                hintText: '98XXXXXXXX',
                                hintStyle: TextStyle(
                                  color: AppColors.muted.withOpacity(0.65),
                                  fontSize: 14,
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                prefixIcon: const Icon(
                                  Icons.phone_outlined,
                                  color: AppColors.purple,
                                  size: 20,
                                ),
                                contentPadding:
                                    const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 12,
                                ),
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
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // SEND OTP BUTTON

                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _sendOtp,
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
                                'Send OTP',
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

                      const SizedBox(height: 18),

                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock_outline,
                            size: 15,
                            color: AppColors.green,
                          ),

                          SizedBox(width: 6),

                          Text(
                            'Your information is kept secure.',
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

                const SizedBox(height: 30),

                // SIGNUP NAVIGATION

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account?",
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.muted,
                      ),
                    ),

                    ApplinkWidget(
                      label: ' Sign up',
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignupPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // FOOTER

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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
