import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:totalx/features/auth/auth_bloc.dart';
import 'package:totalx/features/auth/auth_event.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text('Login or create an Account'),
          Image(image: AssetImage('assets/images/totalxlogin.png')),
          ElevatedButton(
            onPressed: () {
              final token = 'dummy_token';
              context.read<AuthBloc>().add(LoggedInEvent(token));
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }
}
