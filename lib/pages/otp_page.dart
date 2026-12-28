
import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/permission_page.dart';
import 'package:womens_safety_app/widgets/app_background_widget.dart';
import 'package:womens_safety_app/widgets/applink_widget.dart';

class OtpPage extends StatefulWidget {
  final bool showError;
  final String phoneNumber;

  const OtpPage({
    super.key,
    this.showError = false,
    required this.phoneNumber,
  });

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  static const int _length = 6;

  final _controller = List.generate(
    _length,
    (_) => TextEditingController(),
  );

  final _nodes = List.generate(
    _length,
    (_) => FocusNode(),
  );

  Timer? _timer;
  int _seconds = 30;
  late bool _hasError;

  @override
  void initState() {
    super.initState();
    _hasError = widget.showError;
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();

    for (final controller in _controller) {
      controller.dispose();
    }

    for (final node in _nodes) {
      node.dispose();
    }

    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _seconds = 30;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        setState(() {
          if (_seconds > 0) {
            _seconds--;
          }

          if (_seconds == 0) {
            timer.cancel();
          }
        });
      },
    );
  }

  String get _code =>
      _controller.map((controller) => controller.text).join();

  void _onChanged(int index, String value) {
    if (_hasError) {
      setState(() {
        _hasError = false;
      });
    }

    if (value.isNotEmpty && index < _length - 1) {
      _nodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _nodes[index - 1].requestFocus();
    }
  }

  void _verify() {
    if (_code.length != _length) {
      setState(() {
        _hasError = true;
      });
      return;
    }

    // Demo flow: this checks that all six boxes are filled,
    // but does not validate an actual OTP.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const PermissionPage(),
      ),
    );
  }

  void _resendCode() {
    setState(() {
      _hasError = false;

      for (final controller in _controller) {
        controller.clear();
      }
    });

    _startTimer();
    _nodes[0].requestFocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Demo: a new OTP request was made.'),
      ),
    );
  }

  OutlineInputBorder _box(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(13),
      borderSide: BorderSide(
        color: color,
        width: width,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final timeText =
        '00:${_seconds.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackgroundWidget(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),

                // BRANDING

                Center(
                  child: Column(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: AppColors.purpleLight,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: const Icon(
                          Icons.shield_rounded,
                          color: AppColors.purple,
                          size: 40,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'SURAKSHA',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 3,
                          color: AppColors.purpleDark,
                        ),
                      ),

                      const SizedBox(height: 5),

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

                const SizedBox(height: 45),

                // VERIFICATION ICON

                Center(
                  child: Container(
                    height: 105,
                    width: 105,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.purple.withOpacity(0.08),
                          blurRadius: 20,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.mark_email_read_outlined,
                      size: 52,
                      color: AppColors.purple,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // HEADING

                const Center(
                  child: Text(
                    'Verify your number',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Center(
                  child: Text(
                    'Enter the 6-digit verification code sent to',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.muted,
                      height: 1.5,
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                Center(
                  child: Text(
                    widget.phoneNumber,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.purpleDark,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // OTP INPUT CARD

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.94),
                    borderRadius: BorderRadius.circular(23),
                    border: Border.all(
                      color: AppColors.border.withOpacity(0.6),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.purple.withOpacity(0.06),
                        blurRadius: 20,
                        offset: const Offset(0, 7),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Enter verification code',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text,
                        ),
                      ),

                      const SizedBox(height: 22),

                      // SIX OTP BOXES

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(
                          _length,
                          (index) {
                            return SizedBox(
                              width: 43,
                              height: 56,
                              child: TextField(
                                controller: _controller[index],
                                focusNode: _nodes[index],
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(1),
                                ],
                                style: const TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.purpleDark,
                                ),
                                onChanged: (value) {
                                  _onChanged(index, value);
                                },
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: AppColors.background,
                                  contentPadding: EdgeInsets.zero,
                                  enabledBorder: _box(
                                    _hasError
                                        ? AppColors.red
                                        : AppColors.border,
                                    _hasError ? 1.8 : 1.2,
                                  ),
                                  focusedBorder: _box(
                                    _hasError
                                        ? AppColors.red
                                        : AppColors.purple,
                                    2,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      if (_hasError)
                        const Text(
                          'Please enter all 6 digits.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.red,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                      const SizedBox(height: 15),

                      // VERIFY BUTTON

                      SizedBox(
                        width: double.infinity,
                        height: 53,
                        child: ElevatedButton(
                          onPressed: _verify,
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
                                'Verify & Continue',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 9),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 19,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // RESEND COUNTDOWN

                      if (_seconds > 0)
                        Text(
                          'Resend code in $timeText',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        )
                      else
                        ApplinkWidget(
                          label: 'Resend code',
                          onTap: _resendCode,
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // CHANGE NUMBER

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Wrong number?',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.muted,
                        ),
                      ),

                      ApplinkWidget(
                        label: ' Change number',
                        onTap: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                const Center(
                  child: Text(
                    'Help is just a click away.',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.purpleDark,
                      fontWeight: FontWeight.w500,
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
