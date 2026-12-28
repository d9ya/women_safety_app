
import 'package:material_ui/material_ui.dart';

class TrustedContact {
  final String name;
  final String phone;
  final String status;

  const TrustedContact(this.name, this.phone, this.status);

  TrustedContact copyWith({
    String? name,
    String? phone,
    String? status,
  }) {
    return TrustedContact(
      name ?? this.name,
      phone ?? this.phone,
      status ?? this.status,
    );
  }
}

class TrustedContactsStore {
  static final ValueNotifier<List<TrustedContact>> contacts =
      ValueNotifier<List<TrustedContact>>([
    const TrustedContact('Mother', '+977 98XXXXXXXX', 'Accepted'),
    const TrustedContact('Best Friend', '+977 98XXXXXXXX', 'Accepted'),
  ]);

  static void add(TrustedContact contact) {
    contacts.value = [...contacts.value, contact];
  }

  static void update(int index, TrustedContact contact) {
    final updated = [...contacts.value];
    updated[index] = contact;
    contacts.value = updated;
  }

  static void delete(int index) {
    final updated = [...contacts.value];
    updated.removeAt(index);
    contacts.value = updated;
  }
}
