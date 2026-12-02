//Where authentication of email and password is handled.

//import 'package:firebase_auth/firebase_auth.dart';

//sign up function
//try {
  //final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
    //email: emailAddress,
   // password: password,
//  );
//} on FirebaseAuthException catch (e) {
  //if (e.code == 'weak-password') {
    //print('The password provided is too weak.');
  //} else if (e.code == 'email-already-in-use') {
  //  print('The account already exists for that email.');
  //}
//} catch (e) {
 // print(e);
//}

//sign in function
//try {
  //final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
    //email: emailAddress,
    //password: password
  //);
//} on FirebaseAuthException catch (e) {
  //if (e.code == 'user-not-found') {
    //print('No user found for that email.');
  //} else if (e.code == 'wrong-password') {
    //print('Wrong password provided for that user.');
 // }
//}

//signing out function
//await FirebaseAuth.instance.signOut();