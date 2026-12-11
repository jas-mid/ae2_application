//Email and password authentication is handled here.

import 'package:firebase_auth/firebase_auth.dart';

//Sign-up function.
Future<void> signUp(String emailAddress, String password) async {
  //Ensuring that the email and password are not empty before passing them to Firebase Auth.
  if (emailAddress.trim().isEmpty || password.trim().isEmpty) {
    return Future.error('Email and password cannot be empty.');
  }
  try {
    //Sending the details to Firebase to create the user account.
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailAddress.trim(),
      //Password not trimmed to allow spaces.
      password: password,
    );
    //Catching the errors that Firebase returns.
  } on FirebaseAuthException catch (e) {
    if (e.code == 'weak-password') {
      throw 'The password provided is too weak.';
    } else if (e.code == 'email-already-in-use') {
      throw 'The account already exists for that email.';
    } else if (e.code == 'invalid-email') {
      throw 'The email address is not valid.';
    } else {
      throw e.message ?? e.code;
    }
  }
}

//Sign-in function.
Future<void> signIn(String emailAddress, String password) async {
  //Ensuring that the email and password are not empty before passing them to Firebase Auth.
  if (emailAddress.trim().isEmpty || password.trim().isEmpty) {
    return Future.error('Email and password cannot be empty.');
  }
  try {
    //Sending the details to Firebase to sign in the user.
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailAddress.trim(),
      //Password not trimmed to allow spaces.
      password: password,
    );
    //Catching the errors that Firebase returns.
  } on FirebaseAuthException catch (e) {
    if (e.code == 'invalid-credential') {
      throw 'Incorrect email or password.';
    } else if (e.code == 'invalid-email') {
      throw 'The email address is not valid.';
    } else {
      //Returning any other errors that may occur to the user.
      throw e.message ?? e.code;
    }
  }
}

//Sign-out function.
Future<void> signOut() async {
  await FirebaseAuth.instance.signOut();
}
