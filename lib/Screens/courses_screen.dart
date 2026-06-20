import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import '../models/course_model.dart';

class CoursesScreen extends StatefulWidget {
  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().loadCourses();
    });
  }

  void _showCourseDialog({Course? course}) {
    final titleController = TextEditingController(text: course?.title ?? '');
    final bodyController = TextEditingController(text: course?.body ?? '');
    final isEdit = course != null;
    final provider = context.read<CourseProvider>();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Color(0xFF1E293B),
        title: Text(isEdit ? 'Edit Course' : 'Add Course', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Title',
                labelStyle: TextStyle(color: Colors.cyanAccent),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.cyanAccent), borderRadius: BorderRadius.circular(10)),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.cyanAccent, width: 2), borderRadius: BorderRadius.circular(10)),
              ),
            ),
            SizedBox(height: 12),
            TextField(
              controller: bodyController,
              style: TextStyle(color: Colors.white),
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description',
                labelStyle: TextStyle(color: Colors.cyanAccent),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.cyanAccent), borderRadius: BorderRadius.circular(10)),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.cyanAccent, width: 2), borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: TextStyle(color: Colors.white54))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.cyanAccent),
            onPressed: () async {
              final title = titleController.text.trim();
              final body = bodyController.text.trim();
              if (title.isEmpty || body.isEmpty) return;
              Navigator.pop(context);
              bool success;
              if (isEdit) {
                success = await provider.updateCourse(course!.id, title, body);
              } else {
                success = await provider.addCourse(title, body);
              }
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(success ? (isEdit ? 'Course updated!' : 'Course added!') : 'Failed: ${provider.errorMessage}'),
                backgroundColor: success ? Colors.green : Colors.red,
              ));
            },
            child: Text(isEdit ? 'Update' : 'Add', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(Course course) {
    final provider = context.read<CourseProvider>();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Color(0xFF1E293B),
        title: Text('Delete Course', style: TextStyle(color: Colors.white)),
        content: Text('Delete "${course.title}"?', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel', style: TextStyle(color: Colors.white54))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () async {
              Navigator.pop(context);
              final success = await provider.deleteCourse(course.id);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(success ? 'Course deleted!' : 'Failed: ${provider.errorMessage}'),
                backgroundColor: success ? Colors.green : Colors.red,
              ));
            },
            child: Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F172A),
      appBar: AppBar(
        title: Text('API Courses (Offline-Ready)'),
        centerTitle: true,
        backgroundColor: Color(0xFF1E293B),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.cyanAccent,
        child: Icon(Icons.add, color: Colors.black),
        onPressed: () => _showCourseDialog(),
      ),
      body: Consumer<CourseProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              Padding(
                padding: EdgeInsets.all(12),
                child: TextField(
                  onChanged: provider.search,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search courses...',
                    hintStyle: TextStyle(color: Colors.white38),
                    prefixIcon: Icon(Icons.search, color: Colors.cyanAccent),
                    filled: true,
                    fillColor: Color(0xFF1E293B),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ),
              Expanded(child: _buildBody(provider)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(CourseProvider provider) {
    if (provider.state == LoadingState.loading) {
      return Center(child: CircularProgressIndicator(color: Colors.cyanAccent));
    }
    if (provider.state == LoadingState.error) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.cloud_off, color: Colors.redAccent, size: 60),
          SizedBox(height: 16),
          Text('Something went wrong', style: TextStyle(color: Colors.white, fontSize: 16)),
          SizedBox(height: 8),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.cyanAccent),
            onPressed: provider.loadCourses,
            child: Text('Retry', style: TextStyle(color: Colors.black)),
          ),
        ]),
      );
    }
    if (provider.state == LoadingState.empty || provider.filteredCourses.isEmpty) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.inbox, color: Colors.white38, size: 60),
          SizedBox(height: 12),
          Text('No courses found', style: TextStyle(color: Colors.white54)),
        ]),
      );
    }
    return RefreshIndicator(
      onRefresh: provider.loadCourses,
      color: Colors.cyanAccent,
      backgroundColor: Color(0xFF1E293B),
      child: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: provider.filteredCourses.length,
        itemBuilder: (context, index) {
          final course = provider.filteredCourses[index];
          return Container(
            margin: EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(color: Color(0xFF1E293B), borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: Colors.cyanAccent,
                child: Text('${course.id}', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
              title: Text(course.title, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text(course.body, style: TextStyle(color: Colors.white54, fontSize: 12), maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: Icon(Icons.edit, color: Colors.cyanAccent, size: 20), onPressed: () => _showCourseDialog(course: course)),
                IconButton(icon: Icon(Icons.delete, color: Colors.redAccent, size: 20), onPressed: () => _confirmDelete(course)),
              ]),
            ),
          );
        },
      ),
    );
  }
}
