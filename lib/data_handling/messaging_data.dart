//Handling push notifications with Firebase Cloud Messaging.

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:ae2_application/data_handling/firebase_handling.dart';

StreamSubscription<String>? _registeredSub;
String? _deviceID;

//Getting permission from the user to save the device ID for notifications.
Future<void> setUpMessaging() async {
  final messaging = FirebaseMessaging.instance;
  await messaging.requestPermission(provisional: true);

  await _registeredSub?.cancel();
  _registeredSub = messaging.onRegistered.listen((deviceID) async {
    //Saving the device ID to the database.
    _deviceID = deviceID;
    try {
      await db.collection('users').doc(currentUserID).update({
        'deviceIDs': FieldValue.arrayUnion([deviceID]),
      });
    } catch (e) {
      debugPrint("Couldn't save device ID: $e");
    }
  });
  await messaging.register();
}

//Removing the device from the profile if the user is logged out.
Future<void> removeDeviceFromUser() async {
  //Stopping device ID updates so they don't run after logging out.
  await _registeredSub?.cancel();
  _registeredSub = null;
  final deviceID = _deviceID;
  _deviceID = null;
  //Handling calls on a profile without an assigned device.
  if (deviceID == null) return;
  await db.collection('users').doc(currentUserID).update({
    'deviceIDs': FieldValue.arrayRemove([deviceID]),
  });
}
