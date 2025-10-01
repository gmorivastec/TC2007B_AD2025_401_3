// dart - programming language being used in flutter
// made by google
// general use programming language

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import './request.dart';

// more about widgets
// 2 types:
// 1. stateful
// 2. stateless

// stateless

class StatelessExampleWidget extends StatelessWidget {
  const StatelessExampleWidget({super.key});

  // stateless widgets have a build method that must be implemented
  // this is where the UI is built
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("EXAMPLE")),
      body: StatefulExampleWidget()
    );
  }
}

// stateful widget:
// 1. it can have several UIs associated through a state
// 2. you can use state variables!

class StatefulExampleWidget extends StatefulWidget {
  const StatefulExampleWidget({super.key});

  // stateful widgets DON'T have a build method
  // they return a state that has the build method itself
  @override
  State<StatefulExampleWidget> createState() => _StatefulExampleWidgetState();
}

// states belong to a particular widget
// this relationship is established in the inheritance
class _StatefulExampleWidgetState extends State<StatefulExampleWidget> {

  // we're going to add some data to show
  final List<String> content = ["a", "b", "c", "d", "e"];
  final TextStyle textStyle = TextStyle(fontSize: 20.0);

  @override
  Widget build(BuildContext context) {
    return buildList();
  }

  Widget buildList() {
    return ListView.builder(
      padding: EdgeInsets.all(16.0),
      itemCount: content.length,
      itemBuilder: (context, i) {
        return buildRow(content[i]);
      }
    );
  }

  Widget buildRow(String value) {
    return ListTile(
      title: Text(
        value,
        style: textStyle  
      ),
      onTap: () {

        Fluttertoast.showToast(
          msg: "YOU TOUCHED A TILE: $value",
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 2
        );

        // how to navigate
        Navigator.push(
          context, 
          /*
          MaterialPageRoute(
            builder: (context) => DetailViewWidget(externalArg: value)
          ) */
          MaterialPageRoute(
            builder: (context) => RequestDetailWidget()
          ) 
        );
      }

    );
  }
}


class DetailViewWidget extends StatelessWidget {
  const DetailViewWidget({super.key, required this.externalArg});

  final String externalArg;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DETAIL VIEW")),
      body: Center(
        child: Text("SOME INFO TO DISPLAY: $externalArg")
      )
    );
  }
}