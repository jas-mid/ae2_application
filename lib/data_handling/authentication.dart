//where authentication of email and password is handled.

import 'package:firebase_auth/firebase_auth.dart';

//sign up function
Future<void> signUp(String emailAddress, String password) async {
  //ensuring that the email and password are not empty before passing to firebase auth.
  if (emailAddress.trim().isEmpty || password.trim().isEmpty) {
    return Future.error('Email and password cannot be empty.');
  }
  try {
    //sending the details to firebase to create the user account.
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailAddress.trim(),
      //password not trimmed to allow spaces.
      password: password,
    );
    //catching the errors firebase returns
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

//sign in function.
Future<void> signIn(String emailAddress, String password) async {
  //ensuring that the email and password are not empty before passing to firebase auth.
  if (emailAddress.trim().isEmpty || password.trim().isEmpty) {
    return Future.error('Email and password cannot be empty.');
  }
  try {
    //sending the details to firebase to sign in the user.
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: emailAddress.trim(),
      //password not trimmed to allow spaces.
      password: password,
    );
    //catching the errors firebase returns.
  } on FirebaseAuthException catch (e) {
    if (e.code == 'invalid-credential') {
      throw 'Incorrect email or password.';
    } else if (e.code == 'invalid-email') {
      throw 'The email address is not valid.';
    } else {
      //returning any other errors that may occur to the user.
      throw e.message ?? e.code;
    }
  }
}

//signing out function
Future<void> signOut() async {
  await FirebaseAuth.instance.signOut();
}
