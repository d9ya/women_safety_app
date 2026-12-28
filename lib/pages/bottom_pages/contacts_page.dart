
import 'package:material_ui/material_ui.dart';

import 'package:womens_safety_app/app_theme.dart';
import 'package:womens_safety_app/models/trusted_contact.dart';

import 'package:womens_safety_app/widgets/app_background_widget.dart';

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  void _showContactDialog({int? index}) {
    final isEditing = index != null;

    final existing = isEditing
        ? TrustedContactsStore.contacts.value[index]
        : null;

    final nameController = TextEditingController(
      text: existing?.name ?? '',
    );

    final phoneController = TextEditingController(
      text: existing?.phone ?? '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            isEditing ? 'Edit Contact' : 'Add Trusted Contact',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final phone = phoneController.text.trim();

                if (name.isEmpty || phone.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please fill in all fields.'),
                    ),
                  );
                  return;
                }

                if (!isEditing &&
                    TrustedContactsStore.contacts.value.length >= 5) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('You can add up to 5 contacts.'),
                    ),
                  );
                  return;
                }

                final contact = TrustedContact(
                  name,
                  phone,
                  existing?.status ?? 'Pending',
                );

                if (isEditing) {
                  TrustedContactsStore.update(index, contact);
                } else {
                  TrustedContactsStore.add(contact);
                }

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isEditing
                          ? 'Contact updated successfully.'
                          : 'Contact added successfully.',
                    ),
                  ),
                );
              },
              child: Text(isEditing ? 'Save' : 'Add Contact'),
            ),
          ],
        );
      },
    ).then((_) {
      nameController.dispose();
      phoneController.dispose();
    });
  }

  void _deleteContact(int index) {
    final contact = TrustedContactsStore.contacts.value[index];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text('Delete Contact?'),
          content: Text(
            'Are you sure you want to remove ${contact.name} '
            'from your trusted contacts?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),

            TextButton(
              onPressed: () {
                TrustedContactsStore.delete(index);

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Contact deleted successfully.'),
                  ),
                );
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackgroundWidget(
        child: SafeArea(
          child: AnimatedBuilder(
            animation: TrustedContactsStore.contacts,
            builder: (context, child) {
              final contacts = TrustedContactsStore.contacts.value;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Trusted Contacts',
                          style: TextStyle(
                            fontSize: 27,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        const Text(
                          'Your emergency support team.',
                          style: TextStyle(
                            fontSize: 15,
                            color: AppColors.muted,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // SUPPORT BANNER

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: AppColors.purple,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.shield_outlined,
                                color: Colors.white,
                                size: 35,
                              ),

                              SizedBox(width: 14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'You are not alone',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    SizedBox(height: 5),

                                    Text(
                                      'Your trusted people are here to support you.',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Your contacts',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              '${contacts.length} / 5 contacts',
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // CONTACT LIST

                  Expanded(
                    child: contacts.isEmpty
                        ? const Center(
                            child: Text(
                              'No trusted contacts yet.',
                              style: TextStyle(
                                color: AppColors.muted,
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                            ),
                            itemCount: contacts.length,
                            itemBuilder: (context, index) {
                              final contact = contacts[index];

                              return Card(
                                elevation: 1,
                                color: Colors.white,
                                margin: const EdgeInsets.only(
                                  bottom: 13,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.all(12),

                                  leading: CircleAvatar(
                                    radius: 25,
                                    backgroundColor: AppColors.purpleLight,
                                    child: Text(
                                      contact.name.isEmpty
                                          ? '?'
                                          : contact.name[0].toUpperCase(),
                                      style: const TextStyle(
                                        color: AppColors.purple,
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  title: Text(
                                    contact.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),

                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(contact.phone),

                                        const SizedBox(height: 4),

                                        Text(
                                          contact.status,
                                          style: TextStyle(
                                            color: contact.status == 'Accepted'
                                                ? AppColors.green
                                                : AppColors.amberText,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  trailing: PopupMenuButton<String>(
                                    onSelected: (value) {
                                      if (value == 'edit') {
                                        _showContactDialog(index: index);
                                      } else if (value == 'delete') {
                                        _deleteContact(index);
                                      }
                                    },
                                    itemBuilder: (context) => const [
                                      PopupMenuItem(
                                        value: 'edit',
                                        child: Text('Edit'),
                                      ),

                                      PopupMenuItem(
                                        value: 'delete',
                                        child: Text('Delete'),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),

                  // ADD CONTACT BUTTON

                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 18),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () => _showContactDialog(),
                        icon: const Icon(Icons.add),
                        label: const Text(
                          'Add Trusted Contact',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.purple,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
