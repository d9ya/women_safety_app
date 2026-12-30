
import 'package:material_ui/material_ui.dart';

class AppUser {
  final String name;
  final String email;
  final String phone;
  final String bloodGroup;

  const AppUser({
    required this.name,
    required this.email,
    required this.phone,
    required this.bloodGroup,
  });



  AppUser copyWith({
    String? name,
    String? email,
    String? phone,
    String? bloodGroup,
  }) {
    return AppUser(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      bloodGroup: bloodGroup ?? this.bloodGroup,
    );
  }
}



class AppUserStore {
  static final ValueNotifier<AppUser?> currentUser =
      ValueNotifier<AppUser?>(null);



  static void saveUser(AppUser user) {
    currentUser.value = user;
  }



  static bool loginWithPhone(String phone) {
    final user = currentUser.value;

    if (user == null) return false;

    return user.phone == phone;
  }

  // GET USER

  static AppUser? getUser() {
    return currentUser.value;
  }



  static void updateUser(AppUser user) {
    currentUser.value = user;
  }


  static void logout() {
    currentUser.value = null;
  }
}
