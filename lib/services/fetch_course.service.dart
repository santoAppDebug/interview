import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:interview/configs/config.dart';

class FetchCourseService {
  Future<void> fetchCourses() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
    }
  }
}
