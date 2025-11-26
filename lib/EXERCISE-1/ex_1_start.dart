import 'package:flutter/material.dart';


List<Widget> getColorLabels() {
  return colors.map((color) => Text(color)).toList();
}

List<String> colors = ["red", "blue", "green"];


void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView(
            children: [
              Label("Method 1: Loop in Array", bold: true),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var color in colors)
                    Text(color),
                ],
              ),
              Label("Method 2: Map", bold: true),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...colors.map((color) => Text(color)).toList(),
                ],
              ),
              Label("Method 3: Dedicated Function", bold: true),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...getColorLabels(),
                ],
              ),
              

              
              

            ],
          ),
        ),
      ),
    ),
  );
}

class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.bold = false});

  final bool bold;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}

