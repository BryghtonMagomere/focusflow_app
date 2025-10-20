import 'package:flutter/material.dart';

class ProgramDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> program = 
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Program Details'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Program Header
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      program['title'],
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      program['description'],
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Progress', 
                                  style: TextStyle(color: Colors.grey)),
                              Text('${(program['progress'] * 100).toInt()}%',
                                  style: TextStyle(
                                      fontSize: 20, 
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Deadline', 
                                  style: TextStyle(color: Colors.grey)),
                              Text(program['deadline'],
                                  style: TextStyle(
                                      fontSize: 16, 
                                      fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            
            // Modules Section
            Text(
              'Course Modules',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            
            Expanded(
              child: ListView(
                children: [
                  _buildModuleItem('Week 1: Flutter Basics', true),
                  _buildModuleItem('Week 2: UI Prototyping', true),
                  _buildModuleItem('Week 3: State Management', false),
                  _buildModuleItem('Week 4: API Integration', false),
                  _buildModuleItem('Week 5: Final Project', false),
                ],
              ),
            ),
            
            // Action Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF5B67CA),
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  'Continue Learning',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildModuleItem(String title, bool completed) {
    return Card(
      child: ListTile(
        leading: Icon(
          completed ? Icons.check_circle : Icons.radio_button_unchecked,
          color: completed ? Colors.green : Colors.grey,
        ),
        title: Text(title),
        trailing: completed ? Text('Completed', 
                    style: TextStyle(color: Colors.green)) : null,
      ),
    );
  }
}