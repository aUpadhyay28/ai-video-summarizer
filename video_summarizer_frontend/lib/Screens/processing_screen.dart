import 'dart:io';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'result_screen.dart';

class ProcessingScreen extends StatefulWidget {
  final File videoFile;

  ProcessingScreen({required this.videoFile});

  @override
  _ProcessingScreenState createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {

  @override
  void initState() {
    super.initState();
    processVideo();
  }

  Future<void> processVideo() async {

    String summary = await ApiService.uploadVideo(widget.videoFile);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(summary: summary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text("Processing your video..."),

          ],
        ),
      ),
    );
  }
}