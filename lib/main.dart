import 'package:flutter/material.dart';
import 'members_screen.dart';
import 'fees_screen.dart';
import 'member_registration_screen.dart';

void main() {
  runApp(GymManagementApp());
}

class GymManagementApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gym Management System',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Gym Management System')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: ListTile(
                leading: Icon(Icons.people),
                title: Text('Members'),
                subtitle: Text('Manage gym members'),
                onTap: () => Navigator.push(context, 
                  MaterialPageRoute(builder: (context) => MembersScreen())),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.payment),
                title: Text('Fees'),
                subtitle: Text('Manage member fees'),
                onTap: () => Navigator.push(context,    
                  MaterialPageRoute(builder: (context) => FeesScreen())),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.person_add),
                title: Text('Register New Member'),
                subtitle: Text('Add new gym member'),
                onTap: () => Navigator.push(context, 
                  MaterialPageRoute(builder: (context) => MemberRegistrationScreen())),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
