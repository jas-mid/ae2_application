# AE2 Fundamentals of Software Engineering Application

<!-- cspell:words Firestore Lesnitsky Littauer Zenodo pickywawa Rousselet Woźniak -->

![banner](assets/LCSCI6206_canvas_banner2.png)

## Table of Contents

- [About](#about)
- [Install](#install)
- [Usage](#usage)
- [Sources](#sources)

## About

###

All AI use during the project is logged in the [AI Lab Notebook](AI_LAB_NOTEBOOK.md).

## Install

Requirements:

- Flutter 3.47.5 (stable channel)
- Dart 3.13.4
- Target platform: Android (minimum API 24). iOS is not supported.

```sh
git clone https://github.com/jas-mid/ae2_application
cd ae2_application
flutter pub get
```

## Usage

### Android emulator

1. In Android Studio, open **Device Manager**, create a virtual device (API 24 or higher) and start it.
2. Run the app:

```sh
flutter run
```

### Physical Android device

1. On the phone, turn on **Developer options** (tap **Settings > About phone > Build number** seven times), then turn on **USB debugging**.
2. Connect the phone by USB and accept the debugging prompt.
3. Run the app on the device:

```sh
flutter devices
flutter run -d <device_id>
```

### Test account

- Email: `example@example.com`
- Password: `Password`

## Sources

### Used Directly Within the Code

- Flutter. (n.d.). *Simple app state management*. Retrieved December 10, 2026, from [https://docs.flutter.dev/data-and-backend/state-mgmt/simple](https://docs.flutter.dev/data-and-backend/state-mgmt/simple)

- Flyer Chat. (2025). *flutter_chat_ui* (Version 2.11.1) [Computer software]. pub.dev. [https://pub.dev/packages/flutter_chat_ui](https://pub.dev/packages/flutter_chat_ui)

- Flyer Chat. (2026a). *flutter_chat_core* (Version 2.9.1) [Computer software]. pub.dev. [https://pub.dev/packages/flutter_chat_core](https://pub.dev/packages/flutter_chat_core)

- Flyer Chat. (2026b). *flyer_chat_text_message* (Version 2.6.1) [Computer software]. pub.dev. [https://pub.dev/packages/flyer_chat_text_message](https://pub.dev/packages/flyer_chat_text_message)

- Google Firebase. (n.d.-c). *Password authentication*. Firebase documentation. Retrieved December 10, 2026, from [https://firebase.google.com/docs/auth/flutter/password-auth](https://firebase.google.com/docs/auth/flutter/password-auth)

- Google Firebase. (n.d.-e). *signInWithEmailAndPassword method* (firebase_auth Version 7.1.0) [API documentation]. pub.dev. Retrieved December 3, 2026, from [https://pub.dev/documentation/firebase_auth/latest/firebase_auth/FirebaseAuth/signInWithEmailAndPassword.html](https://pub.dev/documentation/firebase_auth/latest/firebase_auth/FirebaseAuth/signInWithEmailAndPassword.html)

- Google Firebase. (2026a). *cloud_firestore* (Version 7.2.0) [Computer software]. pub.dev. [https://pub.dev/packages/cloud_firestore](https://pub.dev/packages/cloud_firestore)

- Google Firebase. (2026b). *firebase_auth* (Version 7.1.0) [Computer software]. pub.dev. [https://pub.dev/packages/firebase_auth](https://pub.dev/packages/firebase_auth)

- Google Firebase. (2026c). *firebase_core* (Version 5.2.0) [Computer software]. pub.dev. [https://pub.dev/packages/firebase_core](https://pub.dev/packages/firebase_core)

- Google Firebase. (2026d). *firebase_messaging* (Version 17.1.0) [Computer software]. pub.dev. [https://pub.dev/packages/firebase_messaging](https://pub.dev/packages/firebase_messaging)

- Lesnitsky, A. (2025). *localstorage* (Version 6.0.0) [Computer software]. pub.dev. [https://pub.dev/packages/localstorage](https://pub.dev/packages/localstorage)

- Littauer, R. (2025). *Standard readme* (Version 1.2.2) [Computer software]. Zenodo. [https://doi.org/10.5281/zenodo.11164868](https://doi.org/10.5281/zenodo.11164868)

- pickywawa. (2026). *infinite_calendar_view* (Version 2.15.0) [Computer software]. pub.dev. [https://pub.dev/packages/infinite_calendar_view](https://pub.dev/packages/infinite_calendar_view)

- Rousselet, R. (2025). *provider* (Version 6.1.5+1) [Computer software]. pub.dev. [https://pub.dev/packages/provider](https://pub.dev/packages/provider)

- Woźniak, A. (2026). *table_calendar* (Version 3.3.0) [Computer software]. pub.dev. [https://pub.dev/packages/table_calendar](https://pub.dev/packages/table_calendar)

- Infinite_calendar_view: Flutter package. Dart packages. (2026b, November 25). https://pub.dev/packages/infinite_calendar_view 

- Localstorage: Flutter package. Dart packages. (2025, March 18). https://pub.dev/packages/localstorage 

### Other Sources

- Google Firebase. (n.d.-a). *Cloud Firestore data model*. Firebase documentation. Retrieved December 10, 2026, from [https://firebase.google.com/docs/firestore/data-model](https://firebase.google.com/docs/firestore/data-model)

- Google Firebase. (n.d.-b). *Get started with Firebase Cloud Messaging in Flutter apps*. Firebase documentation. Retrieved December 10, 2026, from [https://firebase.google.com/docs/cloud-messaging/flutter/get-started](https://firebase.google.com/docs/cloud-messaging/flutter/get-started)

- Google Firebase. (n.d.-d). *Secure data access for users and groups*. Firebase documentation. Retrieved December 10, 2026, from [https://firebase.google.com/docs/firestore/solutions/role-based-access](https://firebase.google.com/docs/firestore/solutions/role-based-access)
