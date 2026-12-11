import 'package:ae2_application/calendar_page.dart';
import 'package:ae2_application/data_handling/messaging_data.dart';
import 'package:ae2_application/deadline_management_page.dart';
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
  //Initialising Firebase before the app starts. Async ensures the app waits for Firebase.
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //Setting up local storage
  await initLocalStorage();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => UserProvider())],
      //creates provider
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
      //creates title for the application
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.teal.shade900)),
      //creates theme for the application
      //Changing the home page depending on login state.
      home: Consumer<UserProvider>(
        //creates provider for logging in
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
  //creates state for home page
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
        //creates title for the home screen
        centerTitle: true,
        //centers the title in the middle of the screen
        actions: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20),
<<<<<<< HEAD
            //makes the image circular on the home screen
            child:Image(
              image: AssetImage('assets/Studdy.png'),
              //displays the picture of the logo
              alignment: AlignmentGeometry.topLeft, 
=======
            child: Image(
              image: AssetImage('assets/Studdy.png'),
              alignment: AlignmentGeometry.topLeft,
>>>>>>> ee6bee1da6f375025112f308ca4e023f1bd7ac56
              semanticLabel: "Studdy Buddy",
            ),
          ),
          IconButton(
            //creates the button for logging out
            icon: Icon(Icons.logout),
            tooltip: 'Log Out',
            onPressed: () async {
              //Removing the device from notifications.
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
            //creates a decent space between the title of the home page and the calendar button
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CalendarPage()),
                  //pushes user to the calendarpage if they push the calendar button
                );
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 80),
                backgroundColor: Color.fromARGB(246, 208, 224, 255),
                //format the color of the button
              ),
              child: Text("Calendar"),
              //text displayed on the button
            ),
            SizedBox(width: 20, height: 20),
            //creates decent space between the chats button and the calendar button

            ElevatedButton(
              //creates button for chats
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StudychatSelection()),
                  //pushes users to the studychatselection if they press the chat button
                );
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 80),
                backgroundColor: Color.fromARGB(246, 208, 224, 255),
                //format the color of the button
              ),
              child: Text("Chats"),
              //text displayed on the button
            ),
            SizedBox(width: 20, height: 20),
            //adds a decent height between the chats button and the next button
            if (!userProvider.isAdmin) ...[
              //shows the study goals button if user is not admin
              ElevatedButton(
                //creates study goals button
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
<<<<<<< HEAD
                      builder: (context) => StudyGoalsOverview(),
                      //pushes the user to studygoalsoverview if they press on the study goals button
=======
                      builder: (context) => StudygoalsOverview(),
>>>>>>> ee6bee1da6f375025112f308ca4e023f1bd7ac56
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(300, 80),
                  backgroundColor: Color.fromARGB(246, 208, 224, 255),
                  //formats the color of the button
                ),
                child: Text("Study Goals"),
                //displays teh text of the button
              ),
            ]
            //Admin-only deadline management page.
            else if (userProvider.isAdmin) ...[
              //displays the manage deadline button if user is an admin
              SizedBox(width: 20, height: 20),
              //creates a decent space between buttons
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DeadlineManagementPage(),
                      //pushes user to DeadlineManagementPage if button is pressed on
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(300, 80),
                  backgroundColor: Color.fromARGB(246, 208, 224, 255),
                  //formats the background color of the button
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
