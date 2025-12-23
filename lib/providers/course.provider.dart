import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:interview/configs/config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CourseProvider extends ChangeNotifier {
  fetchCourses() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final courses = data.map((e) => data.fromJson(e)).toList();

      final pref = await SharedPreferences.getInstance();

      pref.setStringList('courses', courses.map((e) => e.toJson()).toList());
    }
    notifyListeners();
  }
}
