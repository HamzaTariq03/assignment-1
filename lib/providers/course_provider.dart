import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../repositories/course_repository.dart';

enum LoadingState { idle, loading, success, error, empty }

class CourseProvider extends ChangeNotifier {
  final CourseRepository _repository = CourseRepository();

  List<Course> courses = [];
  List<Course> filteredCourses = [];
  LoadingState state = LoadingState.idle;
  String errorMessage = '';
  String searchQuery = '';

  Future<void> loadCourses() async {
    state = LoadingState.loading;
    errorMessage = '';
    notifyListeners();
    try {
      courses = await _repository.getCourses();
      filteredCourses = courses;
      state = courses.isEmpty ? LoadingState.empty : LoadingState.success;
    } catch (e) {
      state = LoadingState.error;
      errorMessage = e.toString();
    }
    notifyListeners();
  }

  void search(String query) {
    searchQuery = query;
    if (query.isEmpty) {
      filteredCourses = courses;
    } else {
      filteredCourses = courses
          .where((c) => c.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  // CREATE
  Future<bool> addCourse(String title, String body) async {
    try {
      final newCourse = await _repository.addCourse(title, body);
      courses.insert(0, newCourse);
      filteredCourses = courses;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // UPDATE - Optimistic UI: update immediately, rollback on failure
  Future<bool> updateCourse(int id, String title, String body) async {
    final index = courses.indexWhere((c) => c.id == id);
    if (index == -1) return false;

    final oldCourse = courses[index];
    final optimisticCourse = oldCourse.copyWith(title: title, body: body);

    courses[index] = optimisticCourse;
    filteredCourses = courses;
    notifyListeners();

    try {
      final updated = await _repository.updateCourse(id, title, body);
      courses[index] = updated;
      filteredCourses = courses;
      notifyListeners();
      return true;
    } catch (e) {
      // Rollback
      courses[index] = oldCourse;
      filteredCourses = courses;
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // DELETE - Optimistic UI: remove immediately, rollback on failure
  Future<bool> deleteCourse(int id) async {
    final index = courses.indexWhere((c) => c.id == id);
    if (index == -1) return false;

    final removedCourse = courses[index];
    courses.removeAt(index);
    filteredCourses = courses;
    notifyListeners();

    try {
      await _repository.deleteCourse(id);
      return true;
    } catch (e) {
      // Rollback
      courses.insert(index, removedCourse);
      filteredCourses = courses;
      errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }
}
