import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:totalx/features/home/home.dart';
import 'package:totalx/firebase_options.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool _googleInitialized = false;

  Future<void> _signInWithGoogle() async {
    try {
      if (!_googleInitialized) {
        await GoogleSignIn.instance.initialize(
          clientId: Platform.isIOS
              ? DefaultFirebaseOptions.ios.iosClientId
              : null,
          serverClientId: '814986494460-4b9rmuu74ob6nj2feu10su463d7mtvhi.apps.googleusercontent.com',
        );
        _googleInitialized = true;
      }

      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Home()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Sign-in failed: $e')));
      }
    } finally {
      if (mounted) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.black, toolbarHeight: 0),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            SizedBox(height: 18),
            Text(
              'Login or create an Account',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 80),
            Align(
              alignment: Alignment.center,
              child: Text(
                'Welcome\nTOTAL-X',
                maxLines: 2,
                style: TextStyle(
                  height: 1.2,
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: const Color.fromARGB(255, 6, 104, 174),
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Container(
                margin: const EdgeInsets.only(top: 30),
                width: MediaQuery.sizeOf(context).width * 0.8,
                child: Image(
                  image: AssetImage('assets/images/totalxlogin.png'),
                ),
              ),
            ),
            SizedBox(height: 100),
            TextButton.icon(
              style: IconButton.styleFrom(
                fixedSize: (Size(MediaQuery.sizeOf(context).width * 0.95, 50)),
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(6.0),
                ),
              ),
              label: Text(
                'Continue with Google',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              icon: SizedBox(
                height: 16,
                width: 16,
                child: Image(image: AssetImage('assets/icons/google.png')),
              ),
              onPressed: () {
                _signInWithGoogle();
              },
            ),
            SizedBox(height: 20),
            Text.rich(
              style: TextStyle(fontSize: 12),
              TextSpan(
                text: 'By Continuing,I agree to Total-X\'s ',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontWeight: FontWeight.w500,
                ),
                children: [
                  TextSpan(
                    text: 'Terms and Conditions',
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                  TextSpan(text: ' & '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                ],
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
