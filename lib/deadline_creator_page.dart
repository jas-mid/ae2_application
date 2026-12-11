import 'package:flutter/material.dart';

class DeadlineCreatorPage extends StatelessWidget{

const DeadlineCreatorPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Creating Deadline"),),
      body: Column(
        children: [
          Text("What is the title of your deadline?"),
          TextField(
            keyboardType: TextInputType.text,
          ),
          Text("What date is it due? (Year-Month-Day)"),
          TextField(
            keyboardType: TextInputType.datetime,
          )

        ],
      ),
    );
  }
}