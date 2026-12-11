// import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/otp_page.dart';
import 'package:womens_safety_app/pages/signup_page.dart';
import 'package:womens_safety_app/widgets/applink_widget.dart';
import 'package:womens_safety_app/widgets/apptextfield_widget.dart';
import 'package:womens_safety_app/widgets/pagescaffold_widget.dart';
import 'package:womens_safety_app/widgets/primary_button_widget.dart';

void _showSnack(BuildContext context, String message){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _phone = TextEditingController();

  @override
  void dispose(){
    _phone.dispose();
    super.dispose();
  }

  void _sendOtp(){
    if (_phone.text.trim().length != 10){
      _showSnack(context, 'Enter a valid 10-digit phone nummber');
      return;
    }
    
    Navigator.push(
      context,
     MaterialPageRoute(builder: (context) => OtpPage(
      phoneNumber: '+977 ${_phone.text.trim()}',
     ),
     ),);
  }
  
  @override
  Widget build(BuildContext context) {
    return Pagescaffold(
      title: 'Welcome back', 
      subtitle: 'Log in with your phone number. we will send you a 6-digit code.',
      bottom: const Text(
        'By continuing you agree to our Terms and Privacy Policy',
        textAlign: TextAlign.center,
        style: AppText.small,
      ), 
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: 68,
                height: 54,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border, width: 1.2),
                ),
                child: const Text('+977', style: AppText.bold,),
              ),
              const SizedBox(width: 12,),
              Expanded(
                child: ApptextfieldWidget(
                  label: 'Phone number',
                  hint: '98XXXXXXXX',
                  controller: _phone,
                  keyborderType: TextInputType.phone,
                  maxLength: 10,
              ),
              ),
            ],
          ),
          const SizedBox(height: 16,),
          PrimaryButtonWidget(label: 'Send OTP', onPressed: _sendOtp),
          const SizedBox(height: 16,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('New here',
              style: TextStyle(fontSize: 15, color: AppColors.muted),),
              ApplinkWidget(
                label: 'Create account',
                onTap: () {Navigator.pushReplacement(
                  context, 
                  MaterialPageRoute(builder: (context) => const SignupPage(),
                  ),
                );
                },
              ),
            ],
          ),
        ],
      ),
      );
  }
}

