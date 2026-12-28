
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/models/trusted_contact.dart';
import 'package:womens_safety_app/pages/home_page.dart';

import 'package:womens_safety_app/widgets/appcard_widget.dart';
import 'package:womens_safety_app/widgets/apptextfield_widget.dart';
import 'package:womens_safety_app/widgets/dashedboarder_widget.dart';
import 'package:womens_safety_app/widgets/outlineapp_button_widget.dart';
import 'package:womens_safety_app/widgets/pagescaffold_widget.dart';
import 'package:womens_safety_app/widgets/primary_button_widget.dart';
import 'package:womens_safety_app/widgets/app_background_widget.dart';

enum ContactsMode { onboarding, tab, manage }

class ContactPage extends StatefulWidget {
  final ContactsMode mode;

  const ContactPage({
    super.key,
    this.mode = ContactsMode.onboarding,
  });

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _name = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _addContact() {
    final name = _name.text.trim();
    final phone = _phone.text.trim();

    if (name.isEmpty || phone.isEmpty) {
      _snack('Enter both a name and a phone number.');
      return;
    }

    if (TrustedContactsStore.contacts.value.length >= 5) {
      _snack('You can add up to 5 trusted contacts.');
      return;
    }

    TrustedContactsStore.add(
      TrustedContact(name, phone, 'Pending'),
    );

    _name.clear();
    _phone.clear();

    FocusScope.of(context).unfocus();
    _snack('Contact added successfully.');
  }

  void _finishSetup() {
    if (TrustedContactsStore.contacts.value.length < 3) {
      _snack('Please add at least 3 trusted contacts.');
      return;
    }

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
      (route) => false,
    );
  }

  Widget _buildContactCard(TrustedContact contact) {
    final isAccepted = contact.status == 'Accepted';

    return AppcardWidget(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.purpleLight,
            child: Text(
              contact.name.isEmpty
                  ? '?'
                  : contact.name[0].toUpperCase(),
              style: const TextStyle(
                color: AppColors.purpleDark,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.name,
                  style: AppText.bold,
                ),
                const SizedBox(height: 4),
                Text(
                  contact.phone,
                  style: AppText.small.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: isAccepted
                  ? AppColors.green.withOpacity(0.10)
                  : AppColors.amberLight,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              contact.status,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: isAccepted
                    ? AppColors.green
                    : AppColors.amberText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddContactSection() {
    return DashedboarderWidget(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.purpleLight,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.person_add_alt_1_rounded,
                    color: AppColors.purple,
                    size: 22,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add a trusted person',
                        style: AppText.bold,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Someone you can count on.',
                        style: AppText.small.copyWith(
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ApptextfieldWidget(
              label: 'Full name',
              hint: 'Enter their name',
              controller: _name,
              keyborderType: TextInputType.name,
            ),

            const SizedBox(height: 14),

            ApptextfieldWidget(
              label: 'Phone number',
              hint: '+977 98XXXXXXXX',
              controller: _phone,
              keyborderType: TextInputType.phone,
            ),

            const SizedBox(height: 18),

            OutlineappButtonWidget(
              label: 'Add contact',
              onPressed: _addContact,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackgroundWidget(
        child: AnimatedBuilder(
          animation: TrustedContactsStore.contacts,
          builder: (context, child) {
            final contacts = TrustedContactsStore.contacts.value;

            return Pagescaffold(
              title: 'Trusted contacts',
              subtitle: 'Add 3 to 5 people who will receive your safety alerts.',

              showBack: widget.mode != ContactsMode.tab,

              bottom: widget.mode == ContactsMode.onboarding
                  ? Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: PrimaryButtonWidget(
                        label: 'Finish setup',
                        onPressed: _finishSetup,
                      ),
                    )
                  : null,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppcardWidget(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.shield_rounded,
                          color: AppColors.purple,
                          size: 27,
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${contacts.length} of 5 contacts added',
                                style: AppText.bold,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'You need at least 3 trusted contacts.',
                                style: AppText.small.copyWith(
                                  color: AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  Row(
                    children: [
                      Text(
                        'Your trusted people',
                        style: AppText.bold,
                      ),
                      const Spacer(),
                      Text(
                        '${contacts.length}/5',
                        style: AppText.small.copyWith(
                          color: AppColors.purple,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  if (contacts.isEmpty)
                    AppcardWidget(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        children: [
                          Icon(
                            Icons.people_outline_rounded,
                            size: 38,
                            color: AppColors.purple.withOpacity(0.65),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No contacts added yet',
                            style: AppText.bold,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Add people you trust using the form below.',
                            textAlign: TextAlign.center,
                            style: AppText.small.copyWith(
                              color: AppColors.muted,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    for (final contact in contacts) ...[
                      _buildContactCard(contact),
                      const SizedBox(height: 10),
                    ],

                  const SizedBox(height: 16),

                  if (contacts.length < 5)
                    _buildAddContactSection()
                  else
                    AppcardWidget(
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.green,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'You have reached the maximum of 5 contacts.',
                              style: AppText.small,
                            ),
                          ),
                        ],
                      ),
                    ),

                  if (widget.mode == ContactsMode.onboarding) ...[
                    const SizedBox(height: 16),
                    Text(
                      'Your trusted contacts will be important when you need help. Choose people who can respond quickly.',
                      textAlign: TextAlign.center,
                      style: AppText.small.copyWith(
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
