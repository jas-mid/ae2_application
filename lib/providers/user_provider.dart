//Holding the current user's profile data.

import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ae2_application/models/app_user.dart';
import 'package:ae2_application/data_handling/user_data.dart';
import 'package:ae2_application/data_handling/messaging_data.dart';

//Provider class.
class UserProvider extends ChangeNotifier {
  AppUser? _user;
  bool _isLoading = true;

  AppUser? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;
  //Setting admin as the default to handle edge cases.
  bool get isAdmin => _user?.isAdmin ?? false;
  List<String> get courseIDs => _user?.courseIDs ?? const [];

  StreamSubscription<User?>? _authSub;
  StreamSubscription<AppUser?>? _profileSub;

  UserProvider() {
    _authSub = FirebaseAuth.instance.authStateChanges().listen((
      authUser,
    ) async {
      await _profileSub?.cancel();
      //Logged out.
      if (authUser == null) {
        _user = null;
        _isLoading = false;
        notifyListeners();
        return;
      }
      //Logged in.
      _isLoading = true;
      notifyListeners();
      try {
        await ensureUserProfileExists(authUser);
      } catch (e) {
        //Signing out so the app returns to the login page instead of loading forever.
        debugPrint('Profile creation failure: $e');
        await FirebaseAuth.instance.signOut();
        return;
      }
      //Stopping if the user logged out or changed while the profile was being checked.
      if (FirebaseAuth.instance.currentUser?.uid != authUser.uid) return;
      _profileSub = streamUser(authUser.uid).listen((profile) {
        _user = profile;
        _isLoading = false;
        notifyListeners();
      });
      //Notifications are optional, so a failure (e.g. on Windows) is only logged.
      setUpMessaging().catchError((e) => debugPrint('Messaging failure: $e'));
    });
  }

  @override
  void dispose() {
    _profileSub?.cancel();
    _authSub?.cancel();
    super.dispose();
  }
}
