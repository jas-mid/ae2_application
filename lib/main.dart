import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.teal.shade900)),
      home: const Home(),
    );
  }
}
class Home extends StatefulWidget{
  const Home({super.key});

  @override
  State <Home> createState() => _HomeState();  

  }
 

 class _HomeState extends State<Home>{

  final List<String> _areas = <String>['Study Chats', 'Study Goals', 'Calendar'];
  

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title: Text("Study Buddy"),),
      body: Center(
        child: ListView.builder(
          itemCount: _areas.length,
          itemBuilder: (context, index){
            final select = _areas[index];
            return ExpansionTile(
              title: Text(_areas[index]));
          },

          ),

      ) ,
    );
  }
  }

