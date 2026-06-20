import 'dart:io';
import '../models/course_model.dart';
import '../services/course_service.dart';
import '../db/db_helper.dart';

class CourseRepository {
  final CourseService _apiService = CourseService();
  final DBHelper _dbHelper = DBHelper.instance;

  Future<bool> _hasInternet() async {
    try {
      final result = await InternetAddress.lookup('jsonplaceholder.typicode.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  // READ - try API first, fallback to local DB (offline-first sync)
  Future<List<Course>> getCourses() async {
    final hasNet = await _hasInternet();
    if (hasNet) {
      try {
        final apiCourses = await _apiService.fetchCourses();
        await _dbHelper.insertCourses(apiCourses);
        return apiCourses;
      } catch (_) {
        return await _dbHelper.getCourses();
      }
    } else {
      return await _dbHelper.getCourses();
    }
  }

  // CREATE
  Future<Course> addCourse(String title, String body) async {
    final hasNet = await _hasInternet();
    if (hasNet) {
      final newCourse = await _apiService.addCourse(title, body);
      await _dbHelper.insertCourse(newCourse);
      return newCourse;
    } else {
      throw Exception('No internet connection. Cannot add course offline.');
    }
  }

  // UPDATE
  Future<Course> updateCourse(int id, String title, String body) async {
    final hasNet = await _hasInternet();
    if (hasNet) {
      final updated = await _apiService.updateCourse(id, title, body);
      await _dbHelper.updateCourse(updated);
      return updated;
    } else {
      throw Exception('No internet connection. Cannot update course offline.');
    }
  }

  // DELETE
  Future<void> deleteCourse(int id) async {
    final hasNet = await _hasInternet();
    if (hasNet) {
      await _apiService.deleteCourse(id);
      await _dbHelper.deleteCourse(id);
    } else {
      throw Exception('No internet connection. Cannot delete course offline.');
    }
  }
}
