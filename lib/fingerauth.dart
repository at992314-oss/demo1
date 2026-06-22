import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';
import 'package:lottie/lottie.dart';

import 'fingerhome.dart';

class FingerAuth extends StatefulWidget {
  const FingerAuth({super.key});

  @override
  State<FingerAuth> createState() => _FingerAuthState();
}

class _FingerAuthState extends State<FingerAuth> {
  final LocalAuthentication auth = LocalAuthentication();

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> checkAuth() async {
    try {
      final isSupported = await auth.isDeviceSupported();
      final canCheck = await auth.canCheckBiometrics;
      final availableBiometrics = await auth.getAvailableBiometrics();

      if (!isSupported || !canCheck) {
        showMessage('Biometric authentication is not supported.');
        return;
      }

      if (availableBiometrics.isEmpty) {
        showMessage(
          'No fingerprint is registered. Add one in device settings.',
        );
        return;
      }

      final authenticated = await auth.authenticate(
        localizedReason: 'Scan your fingerprint to proceed',
        biometricOnly: true,
      );

      if (!mounted) return;

      if (authenticated) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const FingerHome(),
          ),
        );
      } else {
        showMessage('Authentication was cancelled.');
      }
    } on LocalAuthException catch (error) {
      debugPrint(
        'Authentication error: ${error.code} ${error.description}',
      );

      showMessage(
        error.description ?? 'Biometric authentication failed.',
      );
    } catch (error) {
      debugPrint('Unexpected error: $error');
      showMessage('An unexpected error occurred.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(mainAxisAlignment: MainAxisAlignment.center,

        children: [Lottie.asset("lib/assets/fingerprint.json"),
          Center(
            child: ElevatedButton(
              onPressed: checkAuth,
              child: const Text('Authentication'),
            ),
          ),
        ],
      ),
    );
  }
}