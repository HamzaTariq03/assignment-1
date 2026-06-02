import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../services/course_service.dart';

enum LoadingState { idle, loading, success, error }

class CourseController extends ChangeNotifier {
  final CourseService _service = CourseService();

  List<Course> courses = [];
  LoadingState state = LoadingState.idle;
  String errorMessage = '';

  Future<void> loadCourses() async {
    state = LoadingState.loading;
    errorMessage = '';
    notifyListeners();
    try {
      courses = await _service.fetchCourses();
      state = LoadingState.success;
    } catch (e) {
      state = LoadingState.error;
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  Future<bool> addCourse(String title, String body) async {
    try {
      final newCourse = await _service.addCourse(title, body);
      courses.insert(0, newCourse);
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateCourse(int id, String title, String body) async {
    try {
      final updated = await _service.updateCourse(id, title, body);
      final index = courses.indexWhere((c) => c.id == id);
      if (index != -1) {
        courses[index] = updated;
        notifyListeners();
      }
      return true;
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteCourse(int id) async {
    try {
      await _service.deleteCourse(id);
      courses.removeWhere((c) => c.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}
