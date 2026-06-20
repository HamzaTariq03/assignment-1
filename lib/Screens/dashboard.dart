import 'package:assignment/Screens/login.dart';
import 'package:assignment/Screens/courses_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  final subjects = ["Mobile App Development", "Software Re-engineering", "MIS"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F172A),
      appBar: AppBar(
        title: Text("Dashboard"),
        centerTitle: true,
        backgroundColor: Color(0xFF1E293B),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.cyanAccent,
                    child: Icon(Icons.person, size: 40, color: Colors.black),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Welcome User 👋",
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  ...subjects.map((subject) => Container(
                        margin: EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(color: Color(0xFF1E293B), borderRadius: BorderRadius.circular(15)),
                        child: ListTile(
                          leading: Icon(Icons.book, color: Colors.cyanAccent),
                          title: Text(subject, style: TextStyle(color: Colors.white)),
                          trailing: Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
                        ),
                      )),
                  SizedBox(height: 8),
                  Container(
                    margin: EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(color: Color(0xFF0E7490), borderRadius: BorderRadius.circular(15)),
                    child: ListTile(
                      leading: Icon(Icons.cloud_download, color: Colors.cyanAccent),
                      title: Text('API Courses (Offline-Ready)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      subtitle: Text('JSONPlaceholder + SQLite Cache', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      trailing: Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => CoursesScreen()));
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text("LOGOUT", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
