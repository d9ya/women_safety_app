import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/pages/home_page.dart';
import 'package:womens_safety_app/widgets/appcard_widget.dart';
import 'package:womens_safety_app/widgets/apptextfield_widget.dart';
import 'package:womens_safety_app/widgets/dashedboarder_widget.dart';
import 'package:womens_safety_app/widgets/outlineapp_button_widget.dart';
import 'package:womens_safety_app/widgets/pagescaffold_widget.dart';
import 'package:womens_safety_app/widgets/primary_button_widget.dart';

class TrustedContact {
  final String name;
  final String phone;
  final String status;

  const TrustedContact(this.name, this.phone, this.status);
}

/// ONBOARDING WILL SHOW DURING THE SETUP 
enum ContactsMode { onboarding, tab, manage }

class ContactPage extends StatefulWidget {
  final ContactsMode mode;

  const ContactPage({super.key, this.mode = ContactsMode.onboarding});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final List<TrustedContact> _contacts = [
    const TrustedContact('Mother', '+977 98XXXXXXXX', 'Accepted'),
    const TrustedContact('Mother', '+977 98XXXXXXXX', 'Accepted'),
  ];

  final _name = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _addContact() {
    final name = _name.text.trim();
    final phone = _phone.text.trim();
    if (name.isEmpty || phone.isEmpty) {
      _snack('Enter both a name and a phone number');
      return;
    }
    if (_contacts.length >= 5) {
      _snack('You can add upto 5 contacts');
      return;
    }
    setState(() {
      _contacts.add(TrustedContact(name, phone, 'Pending'));
      _name.clear();
      _phone.clear();
    });
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Pagescaffold(
      title: 'Add trusted contacts',
      subtitle: 'Add 3 to 5 people who will get your alert.',
      showBack: widget.mode != ContactsMode.tab,
      bottom: widget.mode == ContactsMode.onboarding
    ? PrimaryButtonWidget(
        label: 'Finish setup',
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => const HomePage(),
            ),
            (route) => false,
          );
        },
      )
          : null,
      child: Column(
        children: [
          for (final c in _contacts) ...[
            AppcardWidget(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.purpleLight,
                    child: Text(
                      c.name.isEmpty ? '?' : c.name[0].toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.purpleDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.name, style: AppText.bold),
                        Text(c.phone, style: AppText.small),
                      ],
                    ),
                  ),
                  Text(
                    c.status,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: c.status == 'Accepted'
                          ? AppColors.green
                          : AppColors.amberText,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 4),
          DashedboarderWidget(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ApptextfieldWidget(
                    label: 'Name',
                    hint: 'Enter a name',
                    controller: _name,
                    keyborderType: TextInputType.text,
                  ),
                  const SizedBox(height: 14),
                  ApptextfieldWidget(
                    label: 'Phone number',
                    hint: '+977',
                    controller: _phone,
                    keyborderType: TextInputType.phone,
                  ),
                  const SizedBox(height: 14),
                  OutlineappButtonWidget(
                    label: 'Add contact',
                    onPressed: _addContact,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}