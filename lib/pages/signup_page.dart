
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/login_page.dart';
import 'package:womens_safety_app/pages/permission_page.dart';
import 'package:womens_safety_app/widgets/applink_widget.dart';
import 'package:womens_safety_app/widgets/apptextfield_widget.dart';
import 'package:womens_safety_app/widgets/pagescaffold_widget.dart';
import 'package:womens_safety_app/widgets/primary_button_widget.dart';

void _showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _blood = TextEditingController();
  final _pin = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _blood.dispose();
    _pin.dispose();
    super.dispose();
  }

void _create() {
  if (_name.text.trim().isEmpty) {
    _showSnack(context, 'Please enter your full name');
  } else if (_phone.text.trim().length != 10) {
    _showSnack(context, 'Enter a valid phone number');
  } else if (_pin.text.length != 4) {
    _showSnack(context, 'PIN must be 4 digits');
  } else {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PermissionPage(),
      ),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Pagescaffold(
      title: 'Create your account',
      subtitle: 'A few details so help can reach you faster.',
      bottom: Column(
        children: [
          PrimaryButtonWidget(
            label: 'Create account',
            onPressed: _create,),
            const SizedBox(height: 8,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Already have an account?',
                style: TextStyle(fontSize: 15, color: AppColors.muted),
              ),
              ApplinkWidget(
  label: 'Log in',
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
          )
        ],
      ),
      child: Column(
        children: [
          ApptextfieldWidget(
            label: 'Full name',
            hint: 'Your name',
            keyborderType: TextInputType.name,
            controller: _name,
          ),
          const SizedBox(height: 16,),
          ApptextfieldWidget(
            label: 'Phone number', 
            hint: '+977 98XXXXXXXX', 
            keyborderType: TextInputType.phone,
            controller: _phone,
            maxLength: 10,
            ),
            const SizedBox(height: 16,),
            ApptextfieldWidget(
              label: 'Blood group(optional)', 
              hint: 'e.g. o+', 
              controller: _blood,
              maxLength: 3, 
              keyborderType: TextInputType.none,
            ),
            const SizedBox(height: 16,),
            ApptextfieldWidget(
              label: 'Create 4-digit app PIN', 
              hint: '...', 
              keyborderType: TextInputType.number,
              maxLength: 4,
              controller: _pin,
              obscure: true,)
        ],
      ),
    );
  }
}