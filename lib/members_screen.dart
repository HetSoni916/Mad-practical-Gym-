import 'package:flutter/material.dart';
import 'member.dart';
import 'database_service.dart';
import 'member_registration_screen.dart';

class MembersScreen extends StatefulWidget {
  @override
  _MembersScreenState createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {
  final DatabaseService _db = DatabaseService();
  List<Member> _members = [];

  @override
  void initState() {
    super.initState();
    _loadMembers();
  }

  void _loadMembers() async {
    final members = await _db.getMembers();
    setState(() => _members = members);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Members'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(
                builder: (context) => MemberRegistrationScreen()));
              _loadMembers();
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _members.length,
        itemBuilder: (context, index) {
          final member = _members[index];
          return Card(
            child: ListTile(
              title: Text(member.name),
              subtitle: Text('${member.membershipPlan} - ${member.email}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.add),
                    onPressed: () => _incrementAttendance(member),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => _deleteMember(member.id),
                  ),
                ],
              ),
              onTap: () => _showMemberDetails(member),
            ),
          );
        },
      ),
    );
  }

  void _incrementAttendance(Member member) async {
    final updatedMember = Member(
      id: member.id,
      name: member.name,
      email: member.email,
      phone: member.phone,
      membershipPlan: member.membershipPlan,
      joinDate: member.joinDate,
      attendance: member.attendance + 1,
    );
    await _db.updateMember(updatedMember);
    _loadMembers();
  }

  void _deleteMember(String memberId) async {
    await _db.deleteMember(memberId);
    _loadMembers();
  }

  void _showMemberDetails(Member member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(member.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Email: ${member.email}'),
            Text('Phone: ${member.phone}'),
            Text('Plan: ${member.membershipPlan}'),
            Text('Joined: ${member.joinDate.toString().split(' ')[0]}'),
            Text('Attendance: ${member.attendance}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }
}