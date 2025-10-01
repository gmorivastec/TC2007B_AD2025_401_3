import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


// https://bitbucket.org/itesmguillermorivas/partial2/raw/45f22905941b70964102fce8caf882b51e988d23/carros.json

// when doing a json request you can work with the json object directly (Map)
// in this example we will define a class that translates that map into an object (not required but nice)

class Car {

  Car({required this.brand, required this.model, required this.year});

  final String brand;
  final String model;
  final int year;

  // let's do a factory method
  // https://en.wikipedia.org/wiki/Factory_method_pattern
  factory Car.fromJSON(Map<String, dynamic> json) {
    return Car(
      brand: json['marca'],
      model: json['modelo'],
      year: json['anio'] 
    );
  }
}

// same as typescript, python, kotlin etc
// you can define a function, var, class, etc anywhere on the file

Future<List<Car>> getCars() async {

  // do the request
  final response = await http.get(
    Uri.parse("https://bitbucket.org/itesmguillermorivas/partial2/raw/45f22905941b70964102fce8caf882b51e988d23/carros.json")
  );

  // https://en.wikipedia.org/wiki/List_of_HTTP_status_codes
  if(response.statusCode == 200) {

    // if everything went ok build and return the car list
    
    // actually parse the json into something
    List<dynamic> jsonResult = jsonDecode(response.body);

    // declare the structure to return
    List<Car> cars = [];

    // iterate through the objects in the json
    for(var current in jsonResult) {

      Car currentCar = Car.fromJSON(current);
      cars.add(currentCar);
    }

    return cars;

  } else {

    throw Exception("REQUEST HAD ERRORS: ${response.statusCode}");
  }
}


class RequestDetailWidget extends StatefulWidget {
  const RequestDetailWidget({super.key});

  @override
  State<RequestDetailWidget> createState() => _RequestDetailWidgetState();
}

class _RequestDetailWidgetState extends State<RequestDetailWidget> {

  // add an instance variable to contain a reference to the future
  late Future<List<Car>> cars;

  // override a lifecycle method
  @override
  void initState() {
    super.initState();

    cars = getCars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("REQUEST VIEW")),
      body: Center(
        child: FutureBuilder(
          future: cars, 
          builder: (context, snapshot) {
            // required: return a widget

            if(snapshot.hasData) {
              
              // if hasData is true it means that the future was solved correctly

              // we are going to return a column
              // a vertical container that stores other widgets

              List<Widget> children = [];

              if(snapshot.data != null) {

                for(var currentCar in snapshot.data!) {
                  children.add(Text("${currentCar.brand} ${currentCar.model} ${currentCar.year}"));

                }
              }

              return Column(children: children);

            } else if(snapshot.hasError) {

              // an issue happened during the resolution of the future
              return Text("${snapshot.error}");
            }

            // if you fall here the future is not yet solved and it hasn't had issues
            return const CircularProgressIndicator();
          }
        )
      )
    );
  }
}
