import 'package:flutter/material.dart';
import 'package:interview/providers/course.provider.dart';
import 'package:provider/provider.dart';

class CourseListingView extends StatefulWidget {
  const CourseListingView({super.key});

  @override
  State<CourseListingView> createState() => _CourseListingViewState();
}

class _CourseListingViewState extends State<CourseListingView> {
  @override
  void initState() {
    super.initState();
    fetchCourses();
  }

  fetchCourses() async {
    await Provider.of<CourseProvider>(context, listen: false).fetchCourses();
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Course Listing')),
      body: Consumer<CourseProvider>(
        builder: (context, ref, child) {
          return Container(
            child: FutureBuilder(
              future: fetchCourses(),
              builder: (context, snapshot) {},
            ),
          );
        },
      ),
    );
  }
}
