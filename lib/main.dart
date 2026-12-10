import 'package:ae2_application/calendar_page.dart';
import 'package:ae2_application/models/studygoals.dart';
import 'package:ae2_application/providers/studygoalsProvider.dart';
import 'package:ae2_application/study_chats/study_groupchats.dart';
import 'package:ae2_application/study_chats/studychat_selection.dart';
import 'package:ae2_application/study_goals/studygoals_overview.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:ae2_application/data_handling/firebase_options.dart';
import 'package:localstorage/localstorage.dart';
import 'package:ae2_application/login_page.dart';
import 'package:ae2_application/data_handling/authentication.dart';

late final ValueNotifier<int> notifier;
void main() async {
  //Initialising firebase before the app starts. async to ensure the app waits for firebase.
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //Providing the study goals data to the whole app.
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();
  notifier = ValueNotifier(int.parse(localStorage.getItem('counter') ?? '0'));
  notifier.addListener(() {
    localStorage.setItem('counter', notifier.value.toString());
  },
  );

  runApp(
    ChangeNotifierProvider(
      create: (context) => StudyGoalsProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Buddy App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.teal.shade900)),
      home: const LoginPage(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    Provider.of<StudyGoalsProvider>(
      context,
      listen: false,
    ).loadStudyGoals(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Study Buddy"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            tooltip: 'Log Out',
            onPressed: () async {
              await signOut();
              if (!context.mounted) return;
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(width: 20, height: 50),
            ElevatedButton(
              child: Text("Calendar"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CalendarPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 80),
                backgroundColor: Color.fromARGB(246, 208, 224, 255),
              ),
            ),
            SizedBox(width: 20, height: 20),

            ElevatedButton(
              child: Text("Study Chats"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StudychatSelection()),
                );
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 80),
                backgroundColor: Color.fromARGB(246, 208, 224, 255),
              ),
            ),

            SizedBox(width: 20, height: 20),

            ElevatedButton(
              child: Text("Study Goals"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StudyGoalsOverview()),
                );
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 80),
                backgroundColor: Color.fromARGB(246, 208, 224, 255),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
