import 'package:flutter/material.dart';

class ProgramListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> programs = [
    {
      'title': 'Flutter Development',
      'description': 'Master mobile app development with Flutter & Dart',
      'progress': 0.6,
      'deadline': 'Dec 15, 2025'
    },
    {
      'title': 'UI/UX Design',
      'description': 'Learn design principles and prototyping',
      'progress': 0.3,
      'deadline': 'Nov 30, 2025'
    },
    {
      'title': 'Backend Integration',
      'description': 'Connect your app with Firebase and REST APIs',
      'progress': 0.1,
      'deadline': 'Jan 10, 2026'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Programs'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: programs.length,
        itemBuilder: (context, index) {
          final program = programs[index];
          return Card(
            margin: EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: Color(0xFF5B67CA),
                child: Text('${(program['progress'] * 100).toInt()}%', 
                    style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
              title: Text(program['title'], 
                        style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 4),
                  Text(program['description']),
                  SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: program['progress'],
                    backgroundColor: Colors.grey[300],
                    color: Color(0xFF5B67CA),
                  ),
                  SizedBox(height: 4),
                  Text('Deadline: ${program['deadline']}', 
                      style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
              onTap: () {
                Navigator.pushNamed(context, '/program-details', 
                    arguments: program);
              },
            ),
          );
        },
      ),
    );
  }
}