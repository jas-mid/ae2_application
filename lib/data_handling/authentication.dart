//Where authentication of email and password is handled.

import 'package:firebase_auth/firebase_auth.dart';

//sign up function
Future<void> signUp(String emailAddress, String password) async {
  if (emailAddress.trim().isEmpty || password.isEmpty) {
    print('Email and password cannot be empty.');
    return;
  }
  try {
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailAddress.trim(),
      password: password,
    );
  } on FirebaseAuthException catch (e) {
    if (e.code == 'weak-password') {
      print('The password provided is too weak.');
    } else if (e.code == 'email-already-in-use') {
      print('The account already exists for that email.');
    } else if (e.code == 'invalid-email') {
      print('The email address is not valid.');
    } else {
      print(e.message ?? e.code);
    }
  } catch (e) {
    print(e);
  }
}

//sign in function
Future<void> signIn(String emailAddress, String password) async {
  if (emailAddress.trim().isEmpty || password.isEmpty) {
    print('Email and password cannot be empty.');
    return;
  }
  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailAddress.trim(),
      password: password,
    );
  } on FirebaseAuthException catch (e) {
    if (e.code == 'invalid-credential') {
      print('Incorrect email or password.');
    } else if (e.code == 'invalid-email') {
      print('The email address is not valid.');
    } else {
      print(e.message ?? e.code);
    }
  } catch (e) {
    print(e);
  }
}

//signing out function
Future<void> signOut() async {
  await FirebaseAuth.instance.signOut();
}
