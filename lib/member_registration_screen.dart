import 'package:flutter/material.dart';
import 'member.dart';
import 'database_service.dart';

class MemberRegistrationScreen extends StatefulWidget {
  @override
  _MemberRegistrationScreenState createState() => _MemberRegistrationScreenState();
}

class _MemberRegistrationScreenState extends State<MemberRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedPlan = 'Basic';
  final DatabaseService _db = DatabaseService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register New Member')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Name'),
                validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email'),
                validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
              ),
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(labelText: 'Phone'),
                validator: (value) => value?.isEmpty ?? true ? 'Required' : null,
              ),
              DropdownButtonFormField<String>(
                value: _selectedPlan,
                decoration: InputDecoration(labelText: 'Membership Plan'),
                items: ['Basic', 'Premium', 'VIP'].map((plan) =>
                  DropdownMenuItem(value: plan, child: Text(plan))).toList(),
                onChanged: (value) => setState(() => _selectedPlan = value!),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _registerMember,
                child: Text('Register Member'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _registerMember() async {
    if (_formKey.currentState!.validate()) {
      final member = Member(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        membershipPlan: _selectedPlan,
        joinDate: DateTime.now(),
      );
      
      await _db.addMember(member);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Member registered successfully')),
      );
    }
  }
}