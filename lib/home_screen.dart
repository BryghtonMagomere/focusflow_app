import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('FocusFlow'),
        actions: [
          IconButton(icon: Icon(Icons.person), onPressed: () {}),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome message
            Text(
              'Good morning, Bryghton!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),
            
            // Today's Tasks section
            Text(
              "Today's Tasks",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 16),
            
            // Task list
            Expanded(
              child: ListView(
                children: [
                  _buildTaskItem('Design Flutter layout', 'Today, 3:00 PM'),
                  _buildTaskItem('Complete Week 2 deliverable', 'Today, 5:00 PM'),
                  _buildTaskItem('Study Dart programming', 'Today, 7:00 PM'),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/programs');
        },
        backgroundColor: Color(0xFF5B67CA),
        child: Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Programs'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Analytics'),
        ],
      ),
    );
  }
  
  Widget _buildTaskItem(String title, String time) {
    return Card(
      child: ListTile(
        leading: Checkbox(value: false, onChanged: (value) {}),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(time),
        trailing: Icon(Icons.more_vert),
      ),
    );
  }
}