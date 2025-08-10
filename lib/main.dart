import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Column and Row Layout',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.grey,
        ),
        body: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
            
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildContainer('1', Colors.red),
                  buildContainer('2', Colors.lightBlueAccent),
                  buildContainer('3', Colors.lightGreen),
                ],
              ),
              const SizedBox(height: 30),

              Container(
                height: 100,
                width: 300,
                alignment: Alignment.center,
                color: Colors.orange,
                child: const Text(
                  'Large Container',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
              const SizedBox(height: 30),

              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildContainer('Left', Colors.yellowAccent),
                  buildContainer('Right', Colors.teal),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget buildContainer(String text, Color color) {
    return Container(
      height: 60,
      width: 60,
      alignment: Alignment.center,
      color: color,
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}