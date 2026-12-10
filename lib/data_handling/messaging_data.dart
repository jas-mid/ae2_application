//Handling push notifications with firebase cloud messaging

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:ae2_application/data_handling/firebase_handling.dart';

StreamSubscription<String>? _registeredSub;
String? _deviceID;

//Getting permission from the user to save device ID for notifications.
Future<void> setUpMessaging() async {
  final messaging = FirebaseMessaging.instance;
  await messaging.requestPermission(provisional: true);

  await _registeredSub?.cancel();
  _registeredSub = messaging.onRegistered.listen((deviceID) {
    //Saving the device ID to the database.
    _deviceID = deviceID;
    db.collection('users').doc(currentUserId).update({
      'deviceIDs': FieldValue.arrayUnion([deviceID]),
    });
  });
  await messaging.register();

  //Removing the device from the profile if the user is logged out.
  Future<void> removeDeviceFromUser() async {
    //Handling calls on a profile without an assigned device.
    if (_deviceID == null) return;
    await db.collection('users').doc(currentUserId).update({
      'deviceIDs': FieldValue.arrayRemove([_deviceID]),
    });
  }
}
