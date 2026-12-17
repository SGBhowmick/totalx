import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:totalx/features/auth/login_screen.dart';
import 'package:totalx/features/home/home.dart';
import 'package:totalx/features/home/users/users_bloc.dart';
import 'package:totalx/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    return BlocProvider(
      create: (_) => UserBloc(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: currentUser != null ? Home() : Login(),
      ),
    );
  }
}
