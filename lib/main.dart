import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart'; // dibuat otomatis oleh: flutterfire configure
import 'providers/cart_provider.dart';
import 'screens/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ChangeNotifierProvider(
    create: (_) => CartProvider(),
    child: const RoyamaApp(),
  ));
}

class RoyamaApp extends StatelessWidget {
  const RoyamaApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Royama Beauty',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE91E63)),
        ),
        home: const AuthGate(),
      );
}
