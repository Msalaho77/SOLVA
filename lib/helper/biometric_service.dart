import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:easy_localization/easy_localization.dart';

class BiometricService {
  static final LocalAuthentication _auth = LocalAuthentication();

  static Future<bool> authenticate(BuildContext context) async {
    try {
      final bool canAuthenticate = await _auth.canCheckBiometrics || await _auth.isDeviceSupported();
      if (!context.mounted) return false;

      if (!canAuthenticate) {
        _showErrorSnackBar(context, tr("biometric_not_supported"));
        return false;
      }

      final bool didAuthenticate = await _auth.authenticate(
        localizedReason: tr("biometric_reason_checkin"),
        options: AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      return didAuthenticate;

    } on PlatformException catch (e) {
      if (!context.mounted) return false;
      _showErrorSnackBar(context, "${tr("biometric_error")}: ${e.message}");
      return false;
    } catch (e) {
      if (!context.mounted) return false;
      _showErrorSnackBar(context, tr("errorException"));
      return false;
    }
  }

  static void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
  }
}