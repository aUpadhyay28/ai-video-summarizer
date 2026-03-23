import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'processing_screen.dart';

class UploadScreen extends StatefulWidget {
  @override
  _UploadScreenState createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {

  File? selectedVideo;

  Future<void> pickVideo() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video,
    );

    if (result != null) {
      setState(() {
        selectedVideo = File(result.files.single.path!);
      });
    }
  }

  void startProcessing() {
    if (selectedVideo != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProcessingScreen(videoFile: selectedVideo!),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Upload Video")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            ElevatedButton(
              onPressed: pickVideo,
              child: Text("Select Video"),
            ),

            SizedBox(height: 20),

            if (selectedVideo != null)
              Text("Selected: ${selectedVideo!.path.split('/').last}"),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: startProcessing,
              child: Text("Start"),
            ),
          ],
        ),
      ),
    );
  }
}