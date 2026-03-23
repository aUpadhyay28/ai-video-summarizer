import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {

  final String summary;

  ResultScreen({required this.summary});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Summary")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Text(
            summary,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}