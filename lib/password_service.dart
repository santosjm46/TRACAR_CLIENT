import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gps_tic_client/l10n/app_localizations.dart';
import 'package:gps_tic_client/preferences.dart';

class PasswordService {
  static final FlutterSecureStorage _secureStorage =
      const FlutterSecureStorage();

  static Future<void> migrate() async {
    final legacyPassword = Preferences.instance.getString(Preferences.password);
    if (legacyPassword != null && legacyPassword.isNotEmpty) {
      final securePassword = await _secureStorage.read(
        key: Preferences.password,
      );
      if (securePassword == null || securePassword.isEmpty) {
        await _secureStorage.write(
          key: Preferences.password,
          value: legacyPassword,
        );
      }
    }
    await Preferences.instance.remove(Preferences.password);
  }

  static Future<bool> authenticate(BuildContext context) async {
    final storedPassword = await _secureStorage.read(key: Preferences.password);
    if (storedPassword == null || storedPassword.isEmpty) return true;
    final controller = TextEditingController();
    bool? result;
    if (context.mounted) {
      result = await showDialog<bool>(
        context: context,
        builder:
            (context) => AlertDialog(
              scrollable: true,
              content: TextField(
                controller: controller,
                autofocus: true,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.passwordLabel,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(AppLocalizations.of(context)!.cancelButton),
                ),
                TextButton(
                  onPressed: () async {
                    if (context.mounted) {
                      Navigator.pop(context, storedPassword == controller.text);
                    }
                  },
                  child: Text(AppLocalizations.of(context)!.okButton),
                ),
              ],
            ),
      );
    }
    controller.dispose();
    if (result != true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.passwordError)),
      );
      return false;
    }
    return result == true;
  }

  static Future<void> setPassword(String password) async {
    if (password.isNotEmpty) {
      await _secureStorage.write(key: Preferences.password, value: password);
    } else {
      await _secureStorage.delete(key: Preferences.password);
    }
  }
}
