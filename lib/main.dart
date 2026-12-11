import 'package:ae2_application/calendar_page.dart';
import 'package:ae2_application/data_handling/messaging_data.dart';
import 'package:ae2_application/deadline_management_page.dart';
import 'package:ae2_application/providers/studygoalsProvider.dart';
import 'package:ae2_application/providers/user_provider.dart';
import 'package:ae2_application/study_chats/studychat_selection.dart';
import 'package:ae2_application/study_goals/studygoals_overview.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:ae2_application/data_handling/firebase_options.dart';
import 'package:localstorage/localstorage.dart';
import 'package:ae2_application/login_page.dart';
import 'package:ae2_application/data_handling/authentication.dart';

void main() async {
  //Initialising firebase before the app starts. async to ensure the app waits for firebase.
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //Setting up local storage.
  await initLocalStorage();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => UserProvider())],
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
      //Changing the home page depending on login state.
      home: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          if (userProvider.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return userProvider.isLoggedIn ? const Home() : const LoginPage();
        },
      ),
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
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Study Buddy"),
        centerTitle: true,
        actions: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20),
<<<<<<< HEAD
            child:Image(image: AssetImage('assets/Studdy.png'),alignment: AlignmentGeometry.topLeft, semanticLabel: "Studdy Buddy",) ,
=======
            child: Image(
              image: AssetImage('assets/Studdy.png'),
              alignment: AlignmentGeometry.topLeft,
            ),
>>>>>>> c02a1c5f5e9b5c9b90d3a5a40df1d05bf2015ae7
          ),
          IconButton(
            icon: Icon(Icons.logout),
            tooltip: 'Log Out',
            onPressed: () async {
              //Remove the device from notifications.
              try {
                await removeDeviceFromUser();
              } catch (e) {
                debugPrint("Couldn't remove notifications: $e");
              }
              await signOut();
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(width: 20, height: 50),
            ElevatedButton(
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
              child: Text("Calendar"),
            ),
            SizedBox(width: 20, height: 20),

            ElevatedButton(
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
              child: Text("Study Chats"),
            ),
            SizedBox(width: 20, height: 20),
            if (!userProvider.isAdmin) ...[
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StudyGoalsOverview(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(300, 80),
                  backgroundColor: Color.fromARGB(246, 208, 224, 255),
                ),
                child: Text("Study Goals"),
              ),
            ]
            //Admin-only deadline management page
            else if (userProvider.isAdmin) ...[
              SizedBox(width: 20, height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DeadlineManagementPage(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(300, 80),
                  backgroundColor: Color.fromARGB(246, 208, 224, 255),
                ),
                child: Text("Manage Deadlines"),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
