import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  static Future<String> uploadVideo(File videoFile) async {

    var request = http.MultipartRequest(
      'POST',
      Uri.parse('http://10.0.2.2:8000/summarize'),
    );

    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        videoFile.path,
      ),
    );

    var response = await request.send();
    var responseData = await response.stream.bytesToString();

    var jsonData = jsonDecode(responseData);

    return jsonData['summary'];
  }
}