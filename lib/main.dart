import 'package:flutter/material.dart';
import 'package:local_auth/local_auth.dart';

final LocalAuthentication auth = LocalAuthentication();

Future<void> authenticate() async {
  List<BiometricType> available = await auth.getAvailableBiometrics();
  print(available);
  bool canCheckBiometrics = await auth.canCheckBiometrics;
  if (canCheckBiometrics) {
    try {
      bool didAuthenticate = await auth.authenticate(
        localizedReason: "Kirish uchun barmoq izi yoki Face ID tasdiqlang",
        options: const AuthenticationOptions(biometricOnly: true),
      );
      if (didAuthenticate) {
        print(" muvaffaqiyatli!");
      } else {
        print("rad etildi!");
      }
    } catch (e) {
      print("Xato: $e");
    }
  }
}



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) => Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => authenticate(),
      ),
    );
  }
}
